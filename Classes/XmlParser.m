//
//  ItemParser.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "XmlParser.h"
#import "XmlParser+GDataXML.h"

#import "Inventory.h"
#import "Theme.h"
#import "Item.h"

#import "CCSprite.h"
#import "GDataXMLNode.h"
#import <CoreGraphics/CGGeometry.h>

//@class GDataXMLDocument;
//@class GDataXMLElement;

#pragma mark XmlParser Extension

@interface XmlParser()

/// Get the path to the XML index file.
+ (NSString*) indexFilePath;

/// Get the path to the XML theme file.
+ (NSString*) dataFilePath;

/// Read position attributes.
+ (CGPoint) getPositionForElement:(GDataXMLElement*)element;
/// Load items into theme.
+ (void) loadItemsFrom:(GDataXMLElement*)element into:(Theme*)theme;
/// Load character into theme.
+ (void) loadCharacterFrom:(GDataXMLElement*)element into:(Theme*)theme;
/// Load backgrounds into theme.
+ (void) loadBackgroundFrom:(GDataXMLElement*)element into:(Theme*)theme;
/// Load themes into inventory.
+ (void) loadThemesFrom:(GDataXMLDocument*)doc into:(Inventory*)inventory;
@end

#pragma mark -
#pragma mark XmlParser Implementation

@implementation XmlParser

+ (NSString*) indexFilePath {
    //return [[NSBundle mainBundle] pathForResource:@"Themes" ofType:@"xml"];
	return [[NSBundle bundleForClass:[self class]] pathForResource:@"Themes" ofType:@"xml"];
}

+ (NSString*) dataFilePath {
    //return [[NSBundle mainBundle] pathForResource:@"Themes" ofType:@"xml"];
	return [[NSBundle bundleForClass:[self class]] pathForResource:@"Themes" ofType:@"xml"];
}

+ (NSArray*) getThemeList {
	NSMutableArray* retval = [[NSMutableArray new] autorelease];
	
	// load XML document
	NSString* filePath = [self indexFilePath];
	GDataXMLDocument* doc = [self loadDocument:filePath];
	
	// get theme elements
#ifdef DEMO
	NSArray* themes = [doc.rootElement nodesForXPath:@"//Patatone/themes/theme[@demo]" error:nil];
#else
	NSArray* themes = [doc.rootElement nodesForXPath:@"//Patatone/themes/theme" error:nil];	
#endif
	for (GDataXMLElement* theme in themes) {
		NSString* name = [self getAttribute:@"name" forElement:theme];
		if (name != nil) {
			[retval addObject:name];
		}
	}
	NSLog(@"found (%d) themes", retval.count);
	
	[doc release];
	return [NSArray arrayWithArray:retval];
}





+ (CGPoint) getPositionForElement:(GDataXMLElement*)element {
	NSArray* elements = [element elementsForName:@"position"];
	if (elements.count > 0) {
		GDataXMLElement* first = (GDataXMLElement*) [elements objectAtIndex:0];
		float x = [self getAttribute:@"x" forElement:first].floatValue;
		float y = [self getAttribute:@"y" forElement:first].floatValue;
		return CGPointMake(x, y);
	}
	return CGPointMake(0, 0);
}

+ (void) loadItemsFrom:(GDataXMLElement*)element into:(Theme*)theme {
	NSArray* nodes = [element nodesForXPath:@"./itemset/item" error:nil];
	for (GDataXMLElement* current in nodes) {
		NSString* name;
		NSString* sound;
		NSString* image;
		
		name = [self getAttribute:@"name" forElement:current];
		if (name == nil)
			continue; // no name, no item!
		
		CGPoint position = [self getPositionForElement:current];
		
		image = [self getValue:@"image" forElement:current];
		if (image == nil)
			continue;
		
		sound = [self getValue:@"sound" forElement:current];
		if (sound == nil)
			continue;
		
		Item* item = [Item itemWithName:image sound:sound];
		NSAssert(item != nil, @"item is nil");
		item.position = position;
		[theme.items addObject:item];
		NSLog(@"added item: %@(%@,%@)", name, image, sound);
	}	
}

+ (void) loadCharacterFrom:(GDataXMLElement*)element into:(Theme*)theme {
	NSArray* nodes = [element nodesForXPath:@"./character" error:nil];
	for (GDataXMLElement* current in nodes) {
		NSString* name;
		NSString* image;
		NSString* sound;
		
		name = [self getAttribute:@"name" forElement:current];
		if (name == nil)
			continue; // no name, no item!
		
		CGPoint position = [self getPositionForElement:current];
		
		image = [self getValue:@"image" forElement:current];
		if (image == nil)
			continue;
		
		sound = [self getValue:@"sound" forElement:current];
		if (sound == nil)
			continue;
		
		Item* character = [Item itemWithName:image sound:sound];
		NSAssert(character != nil, @"character is nil!");
		character.position = position;
		theme.character = character;
		NSLog(@"loaded character: %@(%@)[%@]", name, image, sound);
	}
}

+ (void) loadBackgroundFrom:(GDataXMLElement*)element into:(Theme*)theme {
	NSArray* nodes = [element nodesForXPath:@"./background" error:nil];
	for (GDataXMLElement* current in nodes) {
		NSString* name;
		NSString* image;
		
		name = [self getAttribute:@"name" forElement:current];
		if (name == nil)
			continue; // no name, no item!
		
		image = [self getValue:@"image" forElement:current];
		if (image == nil)
			continue;
		
		CCSprite* background = [CCSprite spriteWithFile:image];
		NSAssert(background != nil, @"background is nil!");
		theme.background = background;
		NSLog(@"loaded background: %@(%@)", name, image);
	}
}

+ (void) loadThemesFrom:(GDataXMLDocument*)doc into:(Inventory*)inventory {
#ifdef DEMO
	NSArray* nodes = [doc nodesForXPath:@"//Patatone/theme[@demo]" error:nil];
#else
	NSArray* nodes = [doc nodesForXPath:@"//Patatone/theme" error:nil];
#endif
	for (GDataXMLElement* current in nodes) {
		NSString* name;
		
		GDataXMLNode* cname = [current attributeForName:@"name"];
		if (cname != nil) {
			name = cname.stringValue;
		} else continue; // skip unnamed nodes
		
		Theme* theme = [[Theme new] autorelease];
		theme.name = name;
		
		//[CCTexture2D setDefaultAlphaPixelFormat:kCCTexture2DPixelFormat_RGB565];
		[self loadBackgroundFrom:current into:theme];
		
		//[CCTexture2D setDefaultAlphaPixelFormat:kCCTexture2DPixelFormat_RGBA8888];
		[self loadCharacterFrom:current into:theme];
		[self loadItemsFrom:current into:theme];
		
		[inventory.themes addObject:theme];
		NSLog(@"added theme: %@", name);
	}
}

+ (Inventory*) loadData {
    NSString* filePath = [self dataFilePath];
    GDataXMLDocument* doc = [self loadDocument:filePath];	
	
	Inventory* inventory = [[Inventory new] autorelease];
	
	[self loadThemesFrom:doc into:inventory];
	NSLog(@"loaded (%d) themes", inventory.themes.count);
	
    [doc release];
    return inventory;
}

@end
