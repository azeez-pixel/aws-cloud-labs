size=$1
reads=$2
writes=$3
read_units=$(( (size + 3) / 4 ))
strong=$(( read_units * reads ))
eventual=$(( (strong + 1) / 2 ))
transactional_read=$(( strong * 2 ))
standard_write=$(( size * writes ))
transactional_write=$(( standard_write * 2 ))
echo "Item size ${size} KB, ${reads} reads and ${writes} writes per second"
echo "Read units per item (4 KB blocks, rounded up): ${read_units}"
echo "RCU strongly consistent: ${strong}"
echo "RCU eventually consistent: ${eventual}"
echo "RCU transactional: ${transactional_read}"
echo "Write units per item (1 KB blocks, rounded up): ${size}"
echo "WCU standard: ${standard_write}"
echo "WCU transactional: ${transactional_write}"
