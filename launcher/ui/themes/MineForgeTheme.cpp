// SPDX-License-Identifier: GPL-3.0-only
/*
 *  MineForge Launcher - tema por defecto con los colores del logo
 *  Basado en PollyMC Continued / Prism Launcher (GPL-3.0)
 */
#include "MineForgeTheme.h"

#include <QObject>

// Brand colors (from the LF logo gradient)
// pink #D6307F, purple #7C4AB5, cyan #1EC8DC
// backgrounds: #0F0620 (deep), #150A2B (window), #1C0F38 (alt), #24134A (buttons)

QString MineForgeTheme::id()
{
    return "mineforge";
}

QString MineForgeTheme::name()
{
    return QObject::tr("MineForge");
}

QString MineForgeTheme::tooltip()
{
    return QObject::tr("Dark theme with the MineForge colors");
}

QPalette MineForgeTheme::colorScheme()
{
    QPalette p;
    p.setColor(QPalette::Window, QColor(0x15, 0x0A, 0x2B));
    p.setColor(QPalette::WindowText, Qt::white);
    p.setColor(QPalette::Base, QColor(0x0F, 0x06, 0x20));
    p.setColor(QPalette::AlternateBase, QColor(0x1C, 0x0F, 0x38));
    p.setColor(QPalette::ToolTipBase, QColor(0x24, 0x13, 0x4A));
    p.setColor(QPalette::ToolTipText, Qt::white);
    p.setColor(QPalette::Text, Qt::white);
    p.setColor(QPalette::Button, QColor(0x24, 0x13, 0x4A));
    p.setColor(QPalette::ButtonText, Qt::white);
    p.setColor(QPalette::BrightText, QColor(0x1E, 0xC8, 0xDC));
    p.setColor(QPalette::Link, QColor(0x1E, 0xC8, 0xDC));
    p.setColor(QPalette::LinkVisited, QColor(0x7C, 0x4A, 0xB5));
    p.setColor(QPalette::Highlight, QColor(0xD6, 0x30, 0x7F));
    p.setColor(QPalette::HighlightedText, Qt::white);
    p.setColor(QPalette::PlaceholderText, QColor(0x9A, 0x8C, 0xB8));
    p.setColor(QPalette::Light, QColor(0x3A, 0x22, 0x6E));
    p.setColor(QPalette::Midlight, QColor(0x2E, 0x1A, 0x5A));
    p.setColor(QPalette::Mid, QColor(0x1C, 0x0F, 0x38));
    p.setColor(QPalette::Dark, QColor(0x0B, 0x04, 0x18));
    p.setColor(QPalette::Shadow, Qt::black);
    return ITheme::fadeInactive(p, fadeAmount(), fadeColor());
}

double MineForgeTheme::fadeAmount()
{
    return 0.5;
}

QColor MineForgeTheme::fadeColor()
{
    return QColor(0x15, 0x0A, 0x2B);
}

bool MineForgeTheme::hasStyleSheet()
{
    return true;
}

QString MineForgeTheme::appStyleSheet()
{
    return QStringLiteral(R"(
QToolTip { color: #ffffff; background-color: #24134A; border: 1px solid #7C4AB5; }

QToolBar {
    background: qlineargradient(x1:0, y1:0, x2:1, y2:0, stop:0 #24104A, stop:0.5 #1A0C36, stop:1 #102236);
    border: none;
    border-bottom: 2px solid #7C4AB5;
    spacing: 4px;
}
QToolBar QToolButton { color: #ffffff; padding: 4px 8px; border-radius: 4px; }
QToolBar QToolButton:hover { background: rgba(214, 48, 127, 0.25); }
QToolBar QToolButton:pressed, QToolBar QToolButton:checked {
    background: qlineargradient(x1:0, y1:0, x2:1, y2:0, stop:0 #D6307F, stop:1 #7C4AB5);
}

QMenuBar { background: #150A2B; color: #ffffff; }
QMenuBar::item:selected { background: #7C4AB5; border-radius: 3px; }
QMenu { background: #1C0F38; color: #ffffff; border: 1px solid #7C4AB5; padding: 4px; }
QMenu::item { padding: 5px 24px 5px 24px; border-radius: 3px; }
QMenu::item:selected {
    background: qlineargradient(x1:0, y1:0, x2:1, y2:0, stop:0 #D6307F, stop:0.5 #7C4AB5, stop:1 #1EC8DC);
    color: #ffffff;
}
QMenu::item:disabled { color: #6E6390; }
QMenu::separator { height: 1px; background: #3A226E; margin: 4px 8px; }

QProgressBar { border: 1px solid #3A226E; border-radius: 4px; background: #0F0620; color: #ffffff; text-align: center; }
QProgressBar::chunk {
    border-radius: 3px;
    background: qlineargradient(x1:0, y1:0, x2:1, y2:0, stop:0 #D6307F, stop:0.5 #7C4AB5, stop:1 #1EC8DC);
}

QTabBar::tab:selected { border-bottom: 2px solid #D6307F; }

QStatusBar { background: #0F0620; color: #C9BEE6; border-top: 1px solid #3A226E; }
)");
}
