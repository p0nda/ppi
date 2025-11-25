# use variables to # use variables to 
INPUT_DIR="/remote-home/share/ppi/dataset/input/pbody_pairs"
MSA_DB_DIR="/remote-home/share/ppi/RoseTTAFold2-PPI/MSADB/protein_omicMSAs/alns/"
OUTPUT_DIR="/remote-home/share/ppi/dataset/output/pbody"

MODEL_PATH="/remote-home/share/ppi/RoseTTAFold2-PPI/src/models/RF2-PPI.pt"


python /remote-home/share/ppi/RoseTTAFold2-PPI/generate_protein_pair_MSA.py $INPUT_DIR $MSA_DB_DIR $OUTPUT_DIR

python /remote-home/share/ppi/RoseTTAFold2-PPI/src/predict_list_PPI.py -list_fn /remote-home/share/ppi/dataset/input/pbody_pairs_input -model_file $MODEL_PATH
nohup python /remote-home/share/ppi/RoseTTAFold2-PPI/src/predict_list_PPI.py -list_fn /remote-home/share/ppi/dataset/input/pbody_pairs_input -model_file $MODEL_PATH > /remote-home/share/ppi/dataset/output/pbody.out