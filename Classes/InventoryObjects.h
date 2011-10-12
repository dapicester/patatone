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
 An object listed in the index XML file.
 */
@interface InventoryObject : NSObject {
	NSString* name;
	BOOL onlyLite;
}

@property (nonatomic, copy) NSString* name;
@property (assign) BOOL onlyLite;

@end


#pragma mark Character

@interface InventoryCharacter : InventoryObject {
	CGPoint position;
}

@property (nonatomic, assign) CGPoint position;

@end


#pragma mark Item

@interface InventoryItem : InventoryObject {
	NSString* imageFile;
	NSString* soundFile;
	CGPoint position;
}

@property (nonatomic, copy) NSString* imageFile;
@property (nonatomic, copy) NSString* soundFile;
@property (nonatomic, assign) CGPoint position;

@end


#pragma mark Theme

@interface InventoryTheme : InventoryObject {
	NSMutableArray* items;
}

@property (nonatomic, retain) NSMutableArray* items;

@end
