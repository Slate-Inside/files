/*
 * SPDX-FileCopyrightText: 2026 techoraye
 *
 * SPDX-License-Identifier: GPL-2.0-or-later
 */

#pragma once

#include "archive/archiveexport.h"

#include <QString>

// The words of the slatearchive worker. In a .cpp of their own so the
// catalog script, which reads src/slate/**/*.cpp, finds them (the worker's
// entry file is .cc).
namespace Slate::Archive::WorkerText
{
SLATE_ARCHIVE_EXPORT QString passwordCaption();
SLATE_ARCHIVE_EXPORT QString passwordCommentLabel();
SLATE_ARCHIVE_EXPORT QString cannotChangeProtected();
}
