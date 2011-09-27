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
#import "Theme.h"

#import "SpriteSheetLoader.h"
#import "cocos2d.h"

@interface XmlParserTestCase : SenTestCase 
@end

@implementation XmlParserTestCase

- (void) testLoadDocument {
	NSString* ok = @"/Users/paolo/Projects/Patatone/Resources/Themes.xml";
	GDataXMLDocument* ok_doc = [[XmlParser loadDocument:ok] autorelease];
	STAssertTrue(ok_doc != nil, nil);
	
	NSString* ko = @"/Users/paolo/Projects/Patatone/Resources/Pippo.xml";
	GDataXMLDocument* ko_doc = [[XmlParser loadDocument:ko] autorelease];
	STAssertTrue(ko_doc == nil, nil);
}

- (void) testLoadThemeList {
	NSArray* list = [XmlParser loadThemeList];
	STAssertTrue(list.count > 0, nil);
}

/*
- (void) testLoadTheme {
	CCSpriteBatchNode* character = [SpriteSheetLoader loadSpritesWithFile:@"characters.plist"
																 andImage:@"characters.png"];
	CCSpriteBatchNode* items = [SpriteSheetLoader loadSpritesWithFile:@"default-items.plist" 
															andImage:@"default-items.png"];
	
	Theme* theme = [XmlParser loadTheme:@"default"];
	STAssertTrue(theme != nil, nil);
	
	[items release];
	[character release];
}
*/

@end
