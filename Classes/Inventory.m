//
//  Inventory.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "Inventory.h"
#import "Theme.h"
#import "XmlParser.h"
#import "SpriteSheetLoader.h"

@class CCSpriteBatchNode;


@implementation Inventory

@synthesize themeList;
@synthesize theme;

- (id) initWithLayerDelegate:(id<LayerDelegate>)ldelegate {
	if ( (self = [super init]) ) {
		delegate = ldelegate;
		
		// load theme list from XML
		self.themeList = [XmlParser loadThemeList];
		
		// load characters sprites
		[self loadCharacters];
		
		// load the first theme
		[self changeTheme:[themeList objectAtIndex:0]];
	}
	return self;
}

- (void) dealloc {
	[themeList release];
	self.themeList = nil;
	[theme release];
	self.theme = nil;
	[super dealloc];
}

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
	
	self.theme = [XmlParser loadTheme:name];
	//[delegate setBackground:theme.background];
	[delegate setCharacter:theme.character];
	[delegate setItems:theme.items];
}

@end
