# Visual Paradigm Export and Formatting Guide

## Purpose

Use this guide to prepare consistent image exports of the five diagrams used in the coursework report. The editable diagram sources remain in `diagrams/`; exported PNG files are stored in `diagrams/images/`.

## Export settings

1. Open or recreate the corresponding model in Visual Paradigm. Use standard UML notation for use case and class diagrams and Crow's Foot notation for the ERD.
2. Select **File → Export → Active Diagram as Image**.
3. Choose PNG and set the scale to 200% when available.
4. Use a white background and include the full diagram boundary and all labels.
5. Save the export with the same numbered filename as its source, for example `03-library-usecase.png`.
6. Replace the corresponding file under `diagrams/images/` and verify that the README and report show the updated image.

## Diagram review

- Keep actor and use-case association lines readable and avoid unnecessary crossings.
- Check the direction of every `<<include>>` and `<<extend>>` arrow.
- Make sure class and ERD multiplicities are visible at both ends of each relationship.
- Confirm that labels, keys, data types, and status fields are legible at the size used in the report.
- Compare the exported image with its `.puml` source so that the rendered figure is not stale.

## Report placement

Insert the five core diagrams near their descriptions: Online Shopping use case and class diagrams, followed by Library Management use case, class, and ER diagrams. Use inline placement, preserve the original aspect ratio, and keep each figure caption directly below its image. After export, review the complete PDF at normal page size and confirm that the report meets the required 8–10 page limit.
