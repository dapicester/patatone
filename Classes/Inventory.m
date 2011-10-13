//
//  Inventory.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "Inventory.h"

#import "InventoryObjects.h"
#import "XmlParser.h"

// make private property read-write
@interface Inventory ()
@property (nonatomic, readwrite) NSInteger currentCharacter;
@property (nonatomic, readwrite) NSInteger currentTheme;
@property (nonatomic, readwrite, retain) InventoryCharacter* character;
@property (nonatomic, readwrite, retain) InventoryTheme* theme;
@end


@implementation Inventory

@synthesize characterList;
@synthesize themeList;
@synthesize currentCharacter;
@synthesize currentTheme;
@dynamic currentCharacterName;
@dynamic currentThemeName;
@synthesize character;
@synthesize theme;

- (id) init {
	if ( (self = [super init]) ) {
		// load configuration from XML
		XmlParser* parser = [XmlParser sharedInstance];
		self.characterList = [parser characterList];
		self.themeList = [parser themeList];
		
		// set the defaults
		currentCharacter = 0;
		currentTheme = 0;
	}
	return self;
}

- (void) dealloc {
	[characterList release];
	[themeList release];
	[character release];
	[theme release];
	[super dealloc];
}

- (NSString*) currentCharacterName {
	InventoryObject* o = [characterList objectAtIndex:currentCharacter];
	return [NSString stringWithString:o.name];
}

- (NSString*) currentThemeName {
	InventoryObject* o = [themeList objectAtIndex:currentTheme];
	return [NSString stringWithString:o.name];
}

- (void) loadTheme:(NSInteger)index {
	self.theme = [[XmlParser sharedInstance] loadTheme:[themeList objectAtIndex:index]];
	self.currentTheme = index;
}

- (void) loadCharacter:(NSInteger)index {
	self.character = [[XmlParser sharedInstance] loadCharacter:[characterList objectAtIndex:index]];
	self.currentCharacter = index;
}

/*
- (void) loadCharacters {
	// preload characters sprite sheets
	NSString* imageFile = @"characters.png";
	NSString* listFile = @"characters.plist";
	CCSpriteBatchNode* charactersNode = [SpriteSheetLoader loadSpritesWithFile:listFile 
																	  andImage:imageFile];
	[delegate setCharactersBatchNode:charactersNode];
}

- (void) changeTheme:(NSString*)name {
	// preload theme sprite sheets
	NSString* imageFile = [NSString stringWithFormat:@"%@-items.png", name];
	NSString* listFile = [NSString stringWithFormat:@"%@-items.plist", name];
	CCSpriteBatchNode* themeNode = [SpriteSheetLoader loadSpritesWithFile:listFile andImage:imageFile];
	[delegate setThemeBatchNode:themeNode];
	
	self.theme = [[XmlParser sharedInstance] loadTheme:name];
	//[delegate setBackground:theme.background];
	[delegate setCharacter:theme.character];
	[delegate setItems:theme.items];
}
 */

@end
