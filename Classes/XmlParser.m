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


@implementation XmlParser

/// Get the path to the XML file
+ (NSString*) dataFilePath {
    return [[NSBundle mainBundle] pathForResource:@"Themes" ofType:@"xml"];
}

/// Load items into theme
+ (void) loadItemsFrom:(GDataXMLElement*)element into:(Theme*)theme {
	NSArray* nodes = [element nodesForXPath:@"./itemset/item" error:nil];
	for (GDataXMLElement* current in nodes) {
		NSString* name;
		NSString* sound;
		NSString* image;
		
		GDataXMLNode* cname = [current attributeForName:@"name"];
		if (cname != nil) {
			name = cname.stringValue;
		} else continue; // no name, no item!
		
		NSArray* images = [current elementsForName:@"image"];
		if (images.count > 0) {
			GDataXMLElement* first = (GDataXMLElement*) [images objectAtIndex:0];
			image = first.stringValue;
		} else continue;
		
		NSArray* sounds = [current elementsForName:@"sound"];
		if (sounds.count > 0) {
			GDataXMLElement* first = (GDataXMLElement*) [sounds objectAtIndex:0];
			sound = first.stringValue;
		} else continue;
		
		Item* item = [Item itemWithName:image sound:sound];
		NSAssert(item != nil, @"item is nil");
		[theme.items addObject:item];
		NSLog(@"added item: %@(%@,%@)", name, image, sound);
	}	
}

/// Load character into theme
+ (void) loadCharacterFrom:(GDataXMLElement*)element into:(Theme*)theme {
	NSArray* nodes = [element nodesForXPath:@"./character" error:nil];
	for (GDataXMLElement* current in nodes) {
		NSString* name;
		NSString* image;
		NSString* sound;
		
		GDataXMLNode* cname = [current attributeForName:@"name"];
		if (cname != nil) {
			name = cname.stringValue;
		} else continue; // skip unnamed nodes
		
		NSArray* images = [current elementsForName:@"image"];
		if (images.count > 0) {
			GDataXMLElement* first = (GDataXMLElement*) [images objectAtIndex:0];
			image = first.stringValue;
		} else continue;
		
		NSArray* sounds = [current elementsForName:@"sound"];
		if (sounds.count > 0) {
			GDataXMLElement* first = (GDataXMLElement*) [sounds objectAtIndex:0];
			sound = first.stringValue;
		} else continue;
		
		Item* character = [Item itemWithName:image sound:sound];
		NSAssert(character != nil, @"character is nil!");
		theme.character = character;
		NSLog(@"loaded character: %@(%@)[%@]", name, image, sound);
	}
}

/// Load backgrounds into theme
+ (void) loadBackgroundFrom:(GDataXMLElement*)element into:(Theme*)theme {
	NSArray* nodes = [element nodesForXPath:@"./background" error:nil];
	for (GDataXMLElement* current in nodes) {
		NSString* name;
		NSString* image;
		
		GDataXMLNode* cname = [current attributeForName:@"name"];
		if (cname != nil) {
			name = cname.stringValue;
		} else continue; // skip unnamed nodes
		
		NSArray* images = [current elementsForName:@"image"];
		if (images.count > 0) {
			GDataXMLElement* first = (GDataXMLElement*) [images objectAtIndex:0];
			image = first.stringValue;
		} else continue;
		
		CCSprite* background = [CCSprite spriteWithFile:image];
		NSAssert(background != nil, @"background is nil!");
		theme.background = background;
		NSLog(@"loaded background: %@(%@)", name, image);
	}
}

/// Load backrounds into inventory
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
	
	NSLog(@"doc == %@\n", doc.rootElement);
	
	Inventory* inventory = [[Inventory new] autorelease];
	
	[self loadThemesFrom:doc into:inventory];
	NSLog(@"loaded (%d) themes", inventory.themes.count);
	
    [doc release];
    [xmlData release];
    return inventory;
}

@end
