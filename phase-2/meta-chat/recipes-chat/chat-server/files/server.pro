QT       += core gui widgets network
greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

TARGET   = chat-server
TEMPLATE = app

SOURCES += main.cpp server.cpp
HEADERS += server.h

CONFIG += c++11
