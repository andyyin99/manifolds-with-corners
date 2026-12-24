(* Copyright (c) 2026 Andy Yin *)
(* SPDX-License-Identifier: GPL-3.0-or-later *)

Get[
  FileNameJoin[{
    If[StringQ[$InputFileName] && $InputFileName =!= "",
      DirectoryName[$InputFileName],
      Directory[]
    ],
    "ManifoldsWithCorners", "Kernel", "ManifoldsWithCorners.wl"
  }]
]
