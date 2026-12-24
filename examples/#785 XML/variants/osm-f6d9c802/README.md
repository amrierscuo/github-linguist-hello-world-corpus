# 0785: XML: `.osm`

OSM XML synthetic test; it does not describe a real place and should not be loaded on OpenStreetMap.

Origin: original example written for the role of this suffix.

Main artifact: `hello.osm`.

Planned check, from the variant folder:

```text
OSM parser local only
```

Expected result: well-formed XML that preserves the greeting; schema/application import not verified

Status: created; syntax and behavior not verified.

This variant has not yet been subjected to its original parser/compiler/host.

Primary sources:

- [https://www.w3.org/TR/xml/](https://www.w3.org/TR/xml/)
- [https://wiki.openstreetmap.org/wiki/OSM_XML](https://wiki.openstreetmap.org/wiki/OSM_XML)
