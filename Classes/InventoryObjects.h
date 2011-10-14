//
//  InventoryObjects.h
//  Patatone
//
//  Created by Paolo D'Apice on 10/10/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CoreGraphics/CGGeometry.h>


/**
 An object listed in configuration XML files.
 */
@interface InventoryObject : NSObject {
	NSString* name;
	BOOL onlyLite;
}

@property (nonatomic, copy) NSString* name;
@property (assign) BOOL onlyLite;

@end


#pragma mark InventoryCharacter

/**
 A character listed in configuration XML files.
 */
@interface InventoryCharacter : InventoryObject {
	CGPoint position;
}

@property (nonatomic, assign) CGPoint position;

@end


#pragma mark InventoryItem

/**
 An item listed in in configuration XML files.
 */
@interface InventoryItem : InventoryObject {
	NSString* imageFile;
	NSString* soundFile;
	CGPoint position;
}

@property (nonatomic, copy) NSString* imageFile;
@property (nonatomic, copy) NSString* soundFile;
@property (nonatomic, assign) CGPoint position;

@end


#pragma mark InventoryTheme

/**
 An item set listed in configuration XML files.
 */
@interface InventoryTheme : InventoryObject {
	NSMutableArray* items;
}

@property (nonatomic, retain) NSMutableArray* items;

@end
