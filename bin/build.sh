#/bin/bash

pushd . > /dev/null

cd ..
#rm -rf target
mkdir target
cd target

cp ../docTemplate/* .
cp ../assets/* .

cd ..

#
# Convert Markdown to LaTeX
#
find . -name '*.md' -print0 | while read -d $'\0' file
do
  if [[ ! -f "$file" ]]
  then
      continue
  fi
  
  fileOut=${file/\.md/\.tex}
  fileOut=${fileOut/\.\//\.\/target\/}
  
  echo "$file -> $fileOut"
  pandoc --chapters -f markdown -t latex -o "$fileOut" "$file"
  
done

echo "---------------------------------------"
ls target
echo "---------------------------------------"

#
# Create PDF document from converted LaTeX sources
#
cd target
pdflatex OpenEyesArchitectureDefinitionDocument
bibtex OpenEyesArchitectureDefinitionDocument
makeglossaries OpenEyesArchitectureDefinitionDocument
pdflatex OpenEyesArchitectureDefinitionDocument
pdflatex OpenEyesArchitectureDefinitionDocument

mv OpenEyesArchitectureDefinitionDocument.pdf "OpenEyes Architecture Definition Document.pdf"

echo "---------------------------------------"
echo "Done. Output: ../target/OpenEyes Architecture Definition Document.pdf"

popd  > /dev/null