# SAFBuilder - Item Packager from CSV

A tool that turns content files and a metadata spreadsheet into a Simple Archive Format package, which easily allows for batch import to DSpace, an Institutional Repository.

See also: [Wiki entry on Simple Archive Format Packager](https://wiki.duraspace.org/display/DSPACE/Simple+Archive+Format+Packager "Simple Archive Format Package wiki entry")

## Similar projects to also consider
**This SAFBuilder tool is looking for a new maintainer & hasn't received updates in some time.**

Other community projects/programs have been developed that also turn a CSV into a Simple Archive Format package. They include:
* https://github.com/jcreel/SAFCreator
* https://github.com/isido/saf-archiver
* https://github.com/lib-uoguelph-ca/dspace-csv-archive


## Installation / Usage
To Install and generate an ItemImport package:

```bash
git clone https://github.com/DSpace-Labs/SAFBuilder.git
cd SAFBuilder
./safbuilder.sh -c src/sample_data/AAA_batch-metadata.csv -z
```

Prerequisites:

 * Command line / terminal
 * Java JDK
 * Git
 * Maven

Help Usage (i.e. ./safbuilder.sh --help):

```
usage: SAFBuilder   
 -c,--csv <arg>   Filename with path of the CSV spreadsheet. This must be
                  in the same directory as the content files
 -h,--help        Display the Help
 -o,--output-name (optional) Name the output directory and ZIP (default: SimpleArchiveFormat)
 -z,--zip         (optional) Create a ZIP named after the output directory
 ```


Input
-----
A spreadsheet (.csv) with the following columns:
* filename for the bitstream/file
* metadata with namespace.element.(qualifer). Examples would be: dc.description or dc.contributor.author
![Image of a sample input spreadsheet with metadata](https://user-images.githubusercontent.com/58014/54175778-6e541a00-4462-11e9-9196-c3a3ae76f6e0.png "sample spreadsheet with metadata")


Output
------
The output directory is created next to the CSV and defaults to `SimpleArchiveFormat`. Use `-o` to change its name. With `-z`, SAFBuilder also creates a ZIP next to the CSV using the same name plus `.zip`. For example, `-o "December batch" -z` creates `December batch/` and `December batch.zip`.

```
SimpleArchiveFormat/
  item_000/
      dublin_core.xml         -- qualified Dublin Core metadata for metadata fields belonging to the dc schema
      metadata_[prefix].xml   -- metadata in another schema, the [prefix] is the short name of the schema as registered with the metadata registry
      contents                -- text file containing one line per filename
      file_1.doc              -- files to be added as bitstreams to the item
      file_2.pdf
  item_001/
      dublin_core.xml
      contents
      file_1.png
  item_...
```

You can then import the SimpleArchiveFormat directory into DSpace as-is (see https://wiki.duraspace.org/display/DSDOC5x/Importing+and+Exporting+Items+via+Simple+Archive+Format for further information). Or you can import the ZIP file into portions of DSpace that enable Batch Import from Zip files.


Other Things
-----

Author: Peter Dietz & DSpace Contributors

Version History:

* Current 
* v5 (2019-03-12) - Use -o to rename output directory
* v4 (2016-05-06) - Use -c to specify csv, and -z to indicate to zip the contents
* v3, v2, v1 - ./safbuilder.sh /path/to/parentDirectory file.csv

Older versions of this tool required a space between the parent directory file path, and the filename of the CSV. The current version combines the path and the filename. It also allows the ability to ZIP the contents.
