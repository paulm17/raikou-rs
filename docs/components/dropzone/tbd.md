# Dropzone: still open

What the marks mean, and what applies to every component, is in the [main list](../tbd.md).

## To do

- It isn't in the gallery, the playground or the test page that covers every component.
- VoiceOver hasn't been tried.

## Blocked by Blood

- Blood doesn't deliver dropped files, so we use our own Objective-C, which an update of Blood can break. What to check, and what Blood's own version must do to replace it, is in [how to change it](develop.md).

## Undecided

- macOS only. On other systems no files ever arrive.
- It can't refuse a kind of file while it is over the zone. The app looks at the paths afterwards.
- Files that another app only makes once they are dropped, such as attachments from Mail, aren't accepted.
- With several windows, the app isn't told which one the files are over.
- Files can't be dragged out of the app.
