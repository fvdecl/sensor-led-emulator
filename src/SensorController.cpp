#include "SensorController.h"

#include <QJsonObject>
#include <QJsonDocument>
#include <cstdio>

namespace {
constexpr int kMeasureIntervalMs = 2000;
constexpr int kPublishIntervalMs = 5000;
constexpr int kClockTickMs = 30;
}

SensorController::SensorController(QObject *parent)
    : QObject(parent)
{
    m_measureTimer.setInterval(kMeasureIntervalMs);
    connect(&m_measureTimer, &QTimer::timeout, this, &SensorController::measure);

    m_publishTimer.setInterval(kPublishIntervalMs);
    connect(&m_publishTimer, &QTimer::timeout, this, &SensorController::publishJson);

    m_clockTimer.setInterval(kClockTickMs);
    connect(&m_clockTimer, &QTimer::timeout, this, &SensorController::tickLedClock);
    m_clockTimer.start();
}

void SensorController::setMinTemp(int value)
{
    if (m_minTemp == value)
        return;
    m_minTemp = value;
    emit minTempChanged();
}

void SensorController::setMaxTemp(int value)
{
    if (m_maxTemp == value)
        return;
    m_maxTemp = value;
    emit maxTempChanged();
}

void SensorController::setLedThreshold(int value)
{
    if (m_ledThreshold == value)
        return;
    m_ledThreshold = value;
    emit ledThresholdChanged();
}

void SensorController::start()
{
    if (m_running)
        return;
    m_running = true;
    emit runningChanged();

    measure();
    m_measureTimer.start();

    publishJson();
    m_publishTimer.start();
}

void SensorController::stop()
{
    if (!m_running)
        return;
    m_running = false;
    emit runningChanged();

    m_measureTimer.stop();
    m_publishTimer.stop();
}

void SensorController::setLedOn(bool on)
{
    applyLedState(on);
}

void SensorController::measure()
{
    const int low = qMin(m_minTemp, m_maxTemp);
    const int high = qMax(m_minTemp, m_maxTemp);

    const double raw = QRandomGenerator::global()->bounded(low * 10, high * 10 + 1);
    m_temperature = raw / 10.0;
    ++m_sampleCount;

    emit temperatureChanged();
    emit sampleCountChanged();

    applyLedState(m_temperature > m_ledThreshold);
}

void SensorController::applyLedState(bool on)
{
    if (m_ledOn == on)
        return;

    m_ledOn = on;

    if (m_ledOn)
        m_ledStopwatch.start();
    else
        m_ledStopwatch.invalidate();

    m_ledElapsedMs = 0;
    emit ledOnChanged();
    emit ledElapsedMsChanged();
}

void SensorController::tickLedClock()
{
    if (!m_ledOn || !m_ledStopwatch.isValid())
        return;

    m_ledElapsedMs = m_ledStopwatch.elapsed();
    emit ledElapsedMsChanged();
}

void SensorController::publishJson()
{
    QJsonObject obj;
    obj["temp"] = m_temperature;
    obj["led"] = m_ledOn ? QStringLiteral("ON") : QStringLiteral("OFF");

    const QJsonDocument doc(obj);
    const QByteArray json = doc.toJson(QJsonDocument::Compact);

    std::fprintf(stdout, "%s\n", json.constData());
    std::fflush(stdout);
}
