git add.
echo -n "what is this changes for?"
read;
git commit -m "${REPLY}"
git push
