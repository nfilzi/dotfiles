initjs() {
  while getopts ":n:" option; do
    case "${option}" in
      n)
        name=${OPTARG}
        ;;
    esac
  done

  if [[ ! ${name}  ]]; then
    echo "Defaulting to 'js_experiment' for your folder name"
    name="js_experiment"
  fi

  echo "Creating ${name} folder.."
  mkdir "${name}"

  cd "${name}"

  echo "Initializing parcel setup"
  echo "*************************************"
  yarn add --dev parcel
  echo "*************************************"

  echo "Running setup in /src folder: html, css & js base files.."
  mkdir "src"

  touch "src/style.css"
  echo "h1 {
  color: hotpink;
  font-family: cursive;
}" > "src/style.css"

  touch "src/app.js"
  echo "console.log('Hello world!')" > "src/app.js"

  touch "src/index.html"
  echo "<!doctype html>
<html lang="en">
  <head>
    <meta charset="utf-8"/>
    <title>My frontend experiment</title>
    <link rel=\"stylesheet\" href=\"style.css\" />
    <script type=\"module\" src=\"app.js\"></script>
  </head>
  <body>
    <h1>Hello, World!</h1>
  </body>
</html>" > "src/index.html"

  echo "Finished!"

  subl .
  subl -a "src/index.html"

  open "http://localhost:1234"
  yarn parcel "src/index.html"
}
