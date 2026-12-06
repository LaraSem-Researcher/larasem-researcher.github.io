// Compiles the stylesheet and the page script, the same steps as the
// `styles` and `scripts` tasks in gulpfile.js, without BrowserSync or Jekyll.
//
//   node scripts/build-assets.js           build once
//   node scripts/build-assets.js --watch   build, then rebuild on every change
//
// Output: assets/css/main.min.css and assets/js/app.min.js. Both are
// committed, because GitHub's build copies them as they are and does not
// compile them. Commit them together with the _sass/ or _js/ change.

const path = require('path');

process.chdir(path.join(__dirname, '..'));

const gulp = require('gulp');
const sass = require('gulp-sass')(require('sass'));
const prefix = require('gulp-autoprefixer');
const cssnano = require('gulp-cssnano');
const rename = require('gulp-rename');
const uglify = require('gulp-uglify');

function styles() {
  return gulp
    .src(['_sass/*.scss'])
    .pipe(sass({ includePaths: ['scss'] }).on('error', sass.logError))
    .pipe(prefix(['last 3 versions', '> 1%', 'ie 8'], { cascade: true }))
    .pipe(rename('main.min.css'))
    .pipe(cssnano())
    .pipe(gulp.dest('assets/css'));
}

function scripts() {
  return gulp
    .src(['_js/app.js'])
    .pipe(rename('app.min.js'))
    .pipe(uglify())
    .pipe(gulp.dest('assets/js'));
}

const build = gulp.parallel(styles, scripts);

build(function(err) {
  if (err) {
    console.error(err);
    process.exit(1);
  }
  console.log('Assets built: assets/css/main.min.css, assets/js/app.min.js');

  if (process.argv.includes('--watch')) {
    gulp.watch(['_sass/*.scss'], styles);
    gulp.watch(['_js/app.js'], scripts);
    console.log('Watching _sass/ and _js/ for changes...');
  }
});
