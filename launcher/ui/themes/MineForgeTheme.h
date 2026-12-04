// SPDX-License-Identifier: GPL-3.0-only
/*
 *  MineForge Launcher - tema por defecto con los colores del logo
 *  Basado en PollyMC Continued / Prism Launcher (GPL-3.0)
 */
#pragma once

#include "FusionTheme.h"

class MineForgeTheme : public FusionTheme {
   public:
    virtual ~MineForgeTheme() {}

    QString id() override;
    QString name() override;
    QString tooltip() override;
    bool hasStyleSheet() override;
    QString appStyleSheet() override;
    QPalette colorScheme() override;
    double fadeAmount() override;
    QColor fadeColor() override;
};
