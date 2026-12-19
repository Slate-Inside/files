/*
 * SPDX-FileCopyrightText: 2026 techoraye
 *
 * SPDX-License-Identifier: GPL-2.0-or-later
 */

// The QML pages of a window (Home in every tab, This PC, the dialogs) share
// one engine, and it goes with the last of them.

#include "slate/jobs/quickhost.h"

#include <QPointer>
#include <QQmlEngine>
#include <QQuickItem>
#include <QQuickWidget>
#include <QTest>

class SlateQuickHostTest : public QObject
{
    Q_OBJECT

private Q_SLOTS:
    void pagesShareOneEngine();
    void engineGoesWithTheLastPage();
};

void SlateQuickHostTest::pagesShareOneEngine()
{
    QQuickWidget *home = Slate::Jobs::quickPage(QStringLiteral("HomePage"));
    QQuickWidget *errors = Slate::Jobs::quickPage(QStringLiteral("ErrorPage"));
    QVERIFY(home->rootObject());
    QVERIFY(errors->rootObject());
    QCOMPARE(home->engine(), errors->engine());
    delete home;
    delete errors;
}

void SlateQuickHostTest::engineGoesWithTheLastPage()
{
    QQuickWidget *first = Slate::Jobs::quickPage(QStringLiteral("HomePage"));
    QQuickWidget *second = Slate::Jobs::quickPage(QStringLiteral("HomePage"));
    QPointer<QQmlEngine> engine = first->engine();
    delete first;
    QCoreApplication::sendPostedEvents(nullptr, QEvent::DeferredDelete);
    QVERIFY(engine);
    QVERIFY(second->rootObject());
    delete second;
    QTRY_VERIFY(!engine);

    // and the next page has an engine of its own again
    QQuickWidget *again = Slate::Jobs::quickPage(QStringLiteral("HomePage"));
    QVERIFY(again->rootObject());
    delete again;
}

QTEST_MAIN(SlateQuickHostTest)

#include "test_quickhost.moc"
