(* Copyright (c) 2026 Andy Yin *)
(* SPDX-License-Identifier: GPL-3.0-or-later *)

With[{root = DirectoryName[DirectoryName[$TestFileName]]},
  Do[
    (* Replace Get before evaluation so a regression cannot read an unintended file. *)
    With[{loader = DeleteCases[ReadList[file, Hold[Expression]], Hold[Null]] /.
        HoldPattern[Get] :> Identity},
      VerificationTest[
        ReleaseHold /@ (loader /. HoldPattern[$InputFileName] :> file),
        {FileNameJoin[{root, "ManifoldsWithCorners", "Kernel", "ManifoldsWithCorners.wl"}]},
        TestID -> FileNameTake[file] <> " resolves the implementation relative to itself"
      ];
      VerificationTest[
        ReleaseHold /@ (loader /. HoldPattern[$InputFileName] -> ""),
        {$Failed},
        TestID -> FileNameTake[file] <> " refuses to load without a filename"
      ]
    ],
    {file, {
      FileNameJoin[{root, "ManifoldsWithCorners.wl"}],
      FileNameJoin[{root, "ManifoldsWithCorners", "Kernel", "init.wl"}]
    }}
  ]
]
