# gnustep-frameworks

## What is gnustep-frameworks?

It is a module required by agnostep-desktop to install GNUstep Frameworks.

> [!CAUTION]
> Do no try to use out of [Agnostep Desktop Wizard](../../../agnostep-desktop).
> 

## List of Frameworks

These Frameworks and Libs will be installed within Agnostep Desktop.

- ALL: install all the following frameworks in one shot.

One by one:

- Addresses: needed by AddressManager, GNUMail...
- HighlighterKit: needed by Gem.
- HKThemes: needed by HighlighterKit
- netclasses: needed by TalkSoup.
- Pantomime: needed by GNUMail.
- PDFKit: needed by GWorkspace Inspector.
- Performance: neeed by Renaissance.
- Renaissance: needed by most of Agnostep Applications and PaperScan.
- RSSKit: needed by Grr.
- SimpleWebKit: needed by several apps like Vespucci.
- StepTalk:  scripting framework used by several apps.
- WebServices: used by ?

> [!NOTE]
> This is a work in progress targeted for Agnostep 3rd Release.

## Purgatory

- DBusKit: build  fails. See [issue](https://github.com/gnustep/libs-dbuskit/issues/7).
- DesktopKit: needed by MountUp, but circular dep with SystemKit
- SystemKit: needed by MountUp, but circular dep with DesktopKit
