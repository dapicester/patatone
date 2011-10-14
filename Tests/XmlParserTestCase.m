//
//  XmlParserTestCase.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/23/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <SenTestingKit/SenTestingKit.h>

#import "XmlParser.h"
#import "XmlParser+GDataXML.h"

#import "Inventory.h"
#import "InventoryObjects.h"
#import "ItemSet.h"

#import "SpriteSheetLoader.h"
#import "cocos2d.h"


@interface XmlParserTestCase : SenTestCase 
@end


static const int NUM_CHARACTERS = 3;
static const int NUM_THEMES = 3;

@implementation XmlParserTestCase

/*
- (void) testLoadDocument {
	NSString* ok = @"/Users/paolo/Projects/Patatone/Resources/Patatone.xml";
	GDataXMLDocument* ok_doc = [[XmlParser loadDocument:ok] autorelease];
	STAssertTrue(ok_doc != nil, nil);
	
	NSString* ko = @"/Users/paolo/Projects/Patatone/Resources/Pippo.xml";
	GDataXMLDocument* ko_doc = [[XmlParser loadDocument:ko] autorelease];
	STAssertTrue(ko_doc == nil, nil);
}
 */

- (void) testSharedInstance {
	STAssertNotNil([XmlParser sharedInstance], nil);
	STAssertNotNil([XmlParser sharedInstance], nil);
}

- (void) testCharacterList {
	NSArray* list = [[XmlParser sharedInstance] characterList];
	STAssertNotNil(list, nil);
	STAssertTrue(list.count > 0, nil);
	STAssertTrue(list.count == NUM_CHARACTERS, nil);
}

- (void) testThemeList {
	NSArray* list = [[XmlParser sharedInstance] themeList];
	STAssertNotNil(list, nil);
	STAssertTrue(list.count > 0, nil);
	STAssertTrue(list.count == NUM_THEMES, nil);
}

- (void) testLoadCharacters {
	NSArray* list = [[XmlParser sharedInstance] characterList];
	for (InventoryObject* object in list) {
		InventoryCharacter* character = [[XmlParser sharedInstance] loadCharacter:object];
		STAssertNotNil(character, nil);
		STAssertNotNil(character.name, nil);
	}
	
}

- (void) testLoadTheme {
	NSArray* list = [[XmlParser sharedInstance] themeList];
	for (InventoryObject* object in list) {
		InventoryTheme* theme = [[XmlParser sharedInstance] loadTheme:object];
		STAssertNotNil(theme, nil);
		STAssertTrue(theme.items.count > 0, nil);
	}
}

@end
