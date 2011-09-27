//
//  ItemParser.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "XmlParser.h"
#import "XmlParser+GDataXML.h"

#import "Theme.h"
#import "Item.h"

#import "CCSprite.h"
#import "GDataXMLNode.h"
#import <CoreGraphics/CGGeometry.h>

//@class GDataXMLDocument;
//@class GDataXMLElement;

#pragma mark XmlParser Extension

@interface XmlParser()

/// Load background into theme.
+ (void) loadBackgroundFrom:(GDataXMLElement*)rootElement into:(Theme*)theme;

/// Load character into theme.
+ (void) loadCharacterFrom:(GDataXMLElement*)rootElement into:(Theme*)theme;

/// Load items into theme.
+ (void) loadItemsFrom:(GDataXMLElement*)element into:(Theme*)theme;

/// Read item/character position.
+ (CGPoint) getPositionForElement:(GDataXMLElement*)element;

@end

#pragma mark -
#pragma mark XmlParser Implementation

@implementation XmlParser

/// Get the path to the XML index file.
+ (NSString*) indexFilePath {
    //return [[NSBundle mainBundle] pathForResource:@"Themes" ofType:@"xml"];
	return [[NSBundle bundleForClass:[self class]] pathForResource:@"Themes" ofType:@"xml"];
}

/// Get the path to the XML theme file.
+ (NSString*) themeFilePath:(NSString*)name {
	//return [[NSBundle mainBundle] pathForResource:name ofType:@"xml"];
	return [[NSBundle bundleForClass:[self class]] pathForResource:name ofType:@"xml"];
}

+ (NSArray*) loadThemeList {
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
		NSString* name = [self getAttribute:@"name" withElement:theme];
		if (name != nil) {
			[retval addObject:name];
		}
	}
	NSLog(@"found (%d) themes", retval.count);
	
	[doc release];
	return [NSArray arrayWithArray:retval];
}

+ (Theme*) loadTheme:(NSString*)name {
	// load XML document
	NSString* filePath = [self themeFilePath:name];
	GDataXMLDocument* doc = [self loadDocument:filePath];
	
	// load theme
	Theme* theme = [[Theme new] autorelease];
	
	NSLog(@"loading theme %@ ...", name);
	//[CCTexture2D setDefaultAlphaPixelFormat:kCCTexture2DPixelFormat_RGB565];
	//[self loadBackgroundFrom:doc.rootElement into:theme];
	
	//[CCTexture2D setDefaultAlphaPixelFormat:kCCTexture2DPixelFormat_RGBA8888];
	[self loadCharacterFrom:doc.rootElement into:theme];
	[self loadItemsFrom:doc.rootElement into:theme];
	
	[doc release];
	return theme;
}

+ (void) loadBackgroundFrom:(GDataXMLElement*)rootElement into:(Theme*)theme {
	GDataXMLElement* bg = [self getElementForXPath:@"//Patatone/theme/background" withElement:rootElement];
	
	NSString* name = [self getAttribute:@"name" withElement:bg];
	NSString* image = [self getElementValue:@"image" withElement:bg];
	NSLog(@"loading background: %@ ...", name);
	
	CCSprite* background = [CCSprite spriteWithFile:image];
	NSAssert(background != nil, @"background is nil!");
	
	theme.background = background;
	NSLog(@"loaded background: %@ (%@)", name, image);
}


+ (void) loadCharacterFrom:(GDataXMLElement*)rootElement into:(Theme*)theme {
	GDataXMLElement* ch = [self getElementForXPath:@"//Patatone/theme/character" withElement:rootElement];
	
	NSString* name = [self getAttribute:@"name" withElement:ch];
	NSString* image = [self getElementValue:@"image" withElement:ch];
	NSString* sound = [self getElementValue:@"sound" withElement:ch];
	CGPoint position = [self getPositionForElement:ch];
	NSLog(@"loading character: %@ ...", name);
	
	Item* character = [Item itemWithName:image sound:sound];
	NSAssert(character != nil, @"character is nil!");
	
	character.initialPosition = position;
	theme.character = character;
	NSLog(@"loaded character: %@ (%@, %@) [%.f,%.f]", name, image, sound, position.x, position.y);
}


+ (void) loadItemsFrom:(GDataXMLElement*)element into:(Theme*)theme {
	NSArray* nodes = [element nodesForXPath:@"//Patatone/theme/itemset/item" error:nil];
	for (GDataXMLElement* current in nodes) {
		NSString* name = [self getAttribute:@"name" withElement:current];
		NSString* image = [self getElementValue:@"image" withElement:current];
		NSString* sound  = [self getElementValue:@"sound" withElement:current];
		CGPoint position = [self getPositionForElement:current];
		NSLog(@"loading item: %@ ...", name);
		
		Item* item = [Item itemWithName:image sound:sound];
		NSAssert(item != nil, @"item is nil");
		
		item.initialPosition = position;
		[theme.items addObject:item];
		NSLog(@"added item: %@ (%@, %@) [%.f,%.f]", name, image, sound, position.x, position.y);
	}	
}


+ (CGPoint) getPositionForElement:(GDataXMLElement*)element {
	//NSLog(@"element: %@", element);
	GDataXMLElement* position = [self getElement:@"position" withElement:element];
	
	NSString* px = [self getAttribute:@"x" withElement:position];
	NSString* py = [self getAttribute:@"y" withElement:position];
	
	if (px != nil && py != nil) {
		return CGPointMake(px.floatValue, py.floatValue);
	}
	return CGPointZero;
}


@end
