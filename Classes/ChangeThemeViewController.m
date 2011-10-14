    //
//  ChangeThemeViewController.m
//  Patatone
//
//  Created by Paolo D'Apice on 9/29/11.
//  Copyright 2011 Paolo D'Apice. All rights reserved.
//

#import "ChangeThemeViewController.h"

#import "Inventory.h"
#import "InventoryObjects.h"

#import "CustomButton.h"
#import "ButtonGroup.h"

static const int CHARACTER_X = 231;
static const int CHARACTER_Y = 150;

static const int ITEMS_X = 631;
static const int ITEMS_Y = 150;

static const int BUTTON_SIZE = 160; // square buttons
static const int BUTTON_PAD = 10;


@implementation ChangeThemeViewController

- (id) init {
	if ( (self = [super init]) ) {
		characterButtons = [ButtonGroup new];
		itemsButtons = [ButtonGroup new];
	}
	return self;
}

- (void) dealloc {
	[characterButtons release];
	[itemsButtons release];
	[super dealloc];
}

- (CustomButton*) buttonWithFrame:(CGRect)frame andTitle:(NSString*)title
					andAction:(SEL)selector {
	CustomButton* button = [CustomButton buttonWithFrame:frame andTitle:title];
	
	[button setFrame:frame];
	[button setTitle:title forState:UIControlStateNormal];
	[button addTarget:self action:selector forControlEvents:UIControlEventTouchUpInside];
	
	return button;
}

#pragma mark Draw view 

- (void) viewDidLoad {
	[super viewDidLoad];
	
	Inventory* inventory = [Inventory sharedInstance];
	
	// add character buttons
	NSUInteger i = 0;
	for (InventoryObject* object in inventory.characterList) {
		CGRect frame = CGRectMake(CHARACTER_X, 
								  CHARACTER_Y + i * (BUTTON_PAD + BUTTON_SIZE), 
								  BUTTON_SIZE, BUTTON_SIZE);
		
		CustomButton* button = [self buttonWithFrame:frame 
										   andTitle:object.name
									 andAction:@selector(characterTapped:)];
#ifdef LITE_VERSION 
		if (!object.onlyLite)
			button.enabled = NO;
#endif
		
		[characterButtons addButton:button];
		[self.view addSubview:button];
		
		i++;
	}
	characterButtons.selected = inventory.currentCharacter;
	
	// add item set buttons
	NSUInteger j = 0;
	for (InventoryObject* object in inventory.themeList) {
		CGRect frame = CGRectMake(ITEMS_X, 
								  ITEMS_Y + j * (BUTTON_PAD + BUTTON_SIZE), 
								  BUTTON_SIZE, BUTTON_SIZE);
		
		CustomButton* button = [self buttonWithFrame:frame andTitle:object.name 
									   andAction:@selector(itemsTapped:)];
#ifdef LITE_VERSION	
		if (!object.onlyLite) 
			button.enabled = NO;
#endif
		
		[itemsButtons addButton:button];
		[self.view addSubview:button];
		
		j++;
	}
	itemsButtons.selected = inventory.currentTheme;
	
}

#pragma mark Business logic 

- (void) viewWillAppear:(BOOL)animated {
	[super viewWillAppear:animated];
	
	Inventory* inventory = [Inventory sharedInstance];
	characterButtons.selected = inventory.currentCharacter;
	itemsButtons.selected = inventory.currentTheme;
}


- (void) viewWillDisappear:(BOOL)animated {
	[super viewWillDisappear:animated];
	
	Inventory* inventory = [Inventory sharedInstance];
	/* TODO: fix the z-order
	if (inventory.currentCharacter != characterButtons.selected) {
		[inventory loadCharacter:characterButtons.selected];
		[[self layerDelegate] reloadCharacter];
	}
	if (inventory.currentTheme != itemsButtons.selected) {
		[inventory loadTheme:itemsButtons.selected];
		[[self layerDelegate] reloadItems];
	}
	 */
	if (inventory.currentCharacter != characterButtons.selected
			|| inventory.currentTheme != itemsButtons.selected) {
		[inventory loadCharacter:characterButtons.selected];
		[[self layerDelegate] reloadCharacter];
		[inventory loadTheme:itemsButtons.selected];
		[[self layerDelegate] reloadItemSet];
	}
}

- (void) characterTapped:(UIButton*)sender {
	characterButtons.selected = [characterButtons indexOfButton:sender];
	//NSLog(@"selected character: %d", characterButtons.selected);
}

- (void) itemsTapped:(UIButton*)sender {
	itemsButtons.selected = [itemsButtons indexOfButton:sender];
	//NSLog(@"selected items: %d", itemsButtons.selected);
}


@end
