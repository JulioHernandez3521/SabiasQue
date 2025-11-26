//
//  ViewController.m
//  Reto 3 - Sabias Que
//
//  Created by Forte Apps on 19/07/20.
//  Copyright © 2020 UVEG. All rights reserved.
//
#import "ViewController.h"

@interface ViewController ()

// UI
@property (nonatomic, strong) UISegmentedControl *categoryControl;
@property (nonatomic, strong) UIButton *showFactButton;
@property (nonatomic, strong) UILabel *factLabel;

// Datos
@property (nonatomic, strong) NSDictionary *facts;
@property (nonatomic, assign) NSInteger currentIndex;

@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    
    // Datos por categoría
    self.facts = @{
        @"Animales": @[
            @"Los delfines duermen con un ojo abierto.",
            @"Los elefantes no pueden saltar.",
            @"Los pulpos tienen tres corazones."
        ],
        @"Espacio": @[
            @"En Venus un día dura más que un año.",
            @"Júpiter tiene más de 90 lunas conocidas.",
            @"El sol representa el 99.8% de la masa del sistema solar."
        ],
        @"Tecnología": @[
            @"El primer iPhone se lanzó en 2007.",
            @"El wifi no significa 'Wireless Fidelity'.",
            @"La primera web se creó en 1991."
        ]
    };
    
    self.currentIndex = 0;
    
    [self setupUI];
}

#pragma mark - UI Setup
- (void)setupUI {
    // Segmented Control
    self.categoryControl = [[UISegmentedControl alloc] initWithItems:@[@"Animales", @"Espacio", @"Tecnología"]];
    self.categoryControl.frame = CGRectMake(40, 130, self.view.frame.size.width - 80, 40);
    self.categoryControl.selectedSegmentIndex = 0;
    [self.categoryControl addTarget:self action:@selector(categoryChanged) forControlEvents:UIControlEventValueChanged];
    [self.view addSubview:self.categoryControl];
    
    // Botón
    self.showFactButton = [UIButton buttonWithType:UIButtonTypeSystem];
    self.showFactButton.frame = CGRectMake(40, 170, self.view.frame.size.width - 80, 50);
    [self.showFactButton setTitle:@"Mostrar dato curioso" forState:UIControlStateNormal];
    self.showFactButton.titleLabel.font = [UIFont boldSystemFontOfSize:18];
    [self.showFactButton addTarget:self action:@selector(showFact) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.showFactButton];
    
    // Label
    self.factLabel = [[UILabel alloc] initWithFrame:CGRectMake(20, 250, self.view.frame.size.width - 40, 200)];
    self.factLabel.font = [UIFont systemFontOfSize:20];
    self.factLabel.numberOfLines = 0;
    self.factLabel.textAlignment = NSTextAlignmentCenter;
    [self.view addSubview:self.factLabel];
}

#pragma mark - Actions

// Cambia la categoría y reinicia el índice
- (void)categoryChanged {
    self.currentIndex = 0;
    self.factLabel.text = @"";
}

- (void)showFact {
    NSString *selectedCategory;
    
    switch (self.categoryControl.selectedSegmentIndex) {
        case 0:
            selectedCategory = @"Animales";
            break;
        case 1:
            selectedCategory = @"Espacio";
            break;
        case 2:
            selectedCategory = @"Tecnología";
            break;
    }
    
    NSArray *categoryFacts = self.facts[selectedCategory];
    
    // Mostrar el siguiente dato
    self.factLabel.text = categoryFacts[self.currentIndex];
    
    // Avanzar al siguiente índice (ciclo)
    self.currentIndex = (self.currentIndex + 1) % categoryFacts.count;
}

@end
