#pragma once

#include <QObject>
#include <QTimer>
#include <QElapsedTimer>
#include <QRandomGenerator>
#include <qqmlintegration.h>

class SensorController : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    QML_SINGLETON

    Q_PROPERTY(bool running READ isRunning NOTIFY runningChanged)
    Q_PROPERTY(double temperature READ temperature NOTIFY temperatureChanged)
    Q_PROPERTY(bool ledOn READ isLedOn NOTIFY ledOnChanged)
    Q_PROPERTY(int minTemp READ minTemp WRITE setMinTemp NOTIFY minTempChanged)
    Q_PROPERTY(int maxTemp READ maxTemp WRITE setMaxTemp NOTIFY maxTempChanged)
    Q_PROPERTY(int ledThreshold READ ledThreshold WRITE setLedThreshold NOTIFY ledThresholdChanged)
    Q_PROPERTY(qint64 ledElapsedMs READ ledElapsedMs NOTIFY ledElapsedMsChanged)
    Q_PROPERTY(int sampleCount READ sampleCount NOTIFY sampleCountChanged)

public:
    explicit SensorController(QObject *parent = nullptr);

    bool isRunning() const { return m_running; }
    double temperature() const { return m_temperature; }
    bool isLedOn() const { return m_ledOn; }
    int minTemp() const { return m_minTemp; }
    int maxTemp() const { return m_maxTemp; }
    int ledThreshold() const { return m_ledThreshold; }
    qint64 ledElapsedMs() const { return m_ledElapsedMs; }
    int sampleCount() const { return m_sampleCount; }

    void setMinTemp(int value);
    void setMaxTemp(int value);
    void setLedThreshold(int value);

public slots:
    void start();
    void stop();
    void setLedOn(bool on);

signals:
    void runningChanged();
    void temperatureChanged();
    void ledOnChanged();
    void minTempChanged();
    void maxTempChanged();
    void ledThresholdChanged();
    void ledElapsedMsChanged();
    void sampleCountChanged();

private slots:
    void measure();
    void publishJson();
    void tickLedClock();

private:
    void applyLedState(bool on);

    QTimer m_measureTimer;
    QTimer m_publishTimer;
    QTimer m_clockTimer;
    QElapsedTimer m_ledStopwatch;

    bool m_running = false;
    double m_temperature = 0.0;
    bool m_ledOn = false;
    int m_minTemp = 20;
    int m_maxTemp = 35;
    int m_ledThreshold = 30;
    qint64 m_ledElapsedMs = 0;
    int m_sampleCount = 0;
};
