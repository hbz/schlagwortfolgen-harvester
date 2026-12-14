default VERSION="prod/";
default AGGREGATION_FILE_NAME = "aggregate_20260901_cgmnf.marcxml.gz";
default CG_AGGREGATION=FLUX_DIR + VERSION + "harvest/" + AGGREGATION_FILE_NAME;
default CG_SWK_OUTPUT=FLUX_DIR + VERSION + "swk-cg.xml";
default TIMESTAMP = "-1";

CG_AGGREGATION
| open-file
| decode-xml
| handle-marcxml
| batch-log("CG TOTAL: ${totalRecords}", batchSize="1000")
| fix(FLUX_DIR + "cg-swk-extract.fix",*)
| batch-log("HBZ CG RECORDS with SWK: ${totalRecords}", batchSize="1000")
| encode-marcxml
| write(CG_SWK_OUTPUT)
;