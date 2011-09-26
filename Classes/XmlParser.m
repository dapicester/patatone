//
//  ItemParser.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/21/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "XmlParser.h"
#import "Inventory.h"
#import "Theme.h"
#import "Item.h"

#import "CCSprite.h"
#import "GDataXMLNode.h"
#import <CoreGraphics/CGGeometry.h>

@implementation XmlParser

/// Get the path to the XML file.
+ (NSString*) dataFilePath {
    return [[NSBundle mainBundle] pathForResource:@"Themes" ofType:@"xml"];
}

/// Read attribute value.
+ (NSString*) getAttribute:(NSString*)name forElement:(GDataXMLElement*)element {
	GDataXMLNode* cname = [element attributeForName:name];
	if (cname != nil) {
		return cname.stringValue;
	}
	
	return nil;
}

/// Read element value.
+ (NSString*) getValue:(NSString*)name forElement:(GDataXMLElement*)element {
	NSArray* elements = [element elementsForName:name];
	if (elements.count > 0) {
		GDataXMLElement* first = (GDataXMLElement*) [elements objectAtIndex:0];
		return first.stringValue;
	}
	
	return nil;
}

/// Read position attributes.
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

/// Load items into theme.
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

/// Load character into theme.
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

/// Load backgrounds into theme.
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

/// Load themes into inventory.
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
    NSData* xmlData = [[NSMutableData alloc] initWithContentsOfFile:filePath];
    NSError* error;
    GDataXMLDocument* doc = [[GDataXMLDocument alloc] initWithData:xmlData 
														   options:0 
															 error:&error];
    if (doc == nil) { 
		NSLog(@"doc == nil");
		// use error for details
		[xmlData release];
		return nil; 
	}
	
	//NSLog(@"doc == %@\n", doc.rootElement);
	
	Inventory* inventory = [[Inventory new] autorelease];
	
	[self loadThemesFrom:doc into:inventory];
	NSLog(@"loaded (%d) themes", inventory.themes.count);
	
    [doc release];
    [xmlData release];
    return inventory;
}

@end
