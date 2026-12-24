(* Copyright (c) 2026 Andy Yin *)
(* SPDX-License-Identifier: GPL-3.0-or-later *)

If[StringQ[$InputFileName] && $InputFileName =!= "",
  Get[FileNameJoin[{
    DirectoryName[$InputFileName],
    "ManifoldsWithCorners", "Kernel", "ManifoldsWithCorners.wl"
  }]],
  $Failed
]
