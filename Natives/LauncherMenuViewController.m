#import "NekoDashboardViewController.h"

@interface NekoDashboardViewController ()

@property (nonatomic, strong) UIImageView *bgView;
@property (nonatomic, strong) CAGradientLayer *scrimLayer;

// Top bar
@property (nonatomic, strong) UIVisualEffectView *topLeftPill;
@property (nonatomic, strong) UILabel *brandLabel;
@property (nonatomic, strong) UIButton *accountPill;
@property (nonatomic, strong) UIVisualEffectView *topRightPill;
@property (nonatomic, strong) UIButton *jitBtn;

// Rails
@property (nonatomic, strong) UIVisualEffectView *leftRail;
@property (nonatomic, strong) UIVisualEffectView *rightRail;
@property (nonatomic, strong) NSMutableArray<UIButton *> *leftButtons;
@property (nonatomic, copy) NSString *selectedLeftKey;

// Skin
@property (nonatomic, strong) UIImageView *skinView;
@property (nonatomic, strong) UILabel *skinNameTag;

// Bottom
@property (nonatomic, strong) UILabel *versionBigLabel;
@property (nonatomic, strong) UIButton *versionChevronBtn;
@property (nonatomic, strong) UIButton *versionSettingsBtn;
@property (nonatomic, strong) UILabel *metaLineLabel;
@property (nonatomic, strong) UIButton *playBtn;

// Values supplied before viewDidLoad
@property (nonatomic, copy) NSString *pendingAccountName;
@property (nonatomic, copy) NSString *pendingAccountMode;
@property (nonatomic, strong, nullable) UIImage *pendingAvatar;
@property (nonatomic, copy) NSString *pendingVersionTitle;
@property (nonatomic, copy) NSString *pendingVersion;
@property (nonatomic, copy) NSString *pendingLoader;
@property (nonatomic, copy) NSString *pendingJava;
@property (nonatomic, strong, nullable) UIImage *pendingSkinImage;
@property (nonatomic, copy) NSString *pendingSkinTag;
@property (nonatomic, strong, nullable) UIImage *pendingBackgroundImage;
@property (nonatomic, copy) NSString *pendingJITStatus;
@property (nonatomic, assign) BOOL pendingJITActive;

@end

@implementation NekoDashboardViewController

#pragma mark - Colors

static UIColor *NekoPlayPurple(void) {
    return [UIColor colorWithRed:0.46 green:0.32 blue:0.92 alpha:1.0];
}

static UIColor *NekoRailActiveTint(void) {
    return [UIColor colorWithRed:0.62 green:0.48 blue:1.0 alpha:0.28];
}

#pragma mark - Lifecycle

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor =
        [UIColor colorWithRed:0.07 green:0.07 blue:0.09 alpha:1.0];

    self.leftButtons = [NSMutableArray array];
    self.selectedLeftKey = @"home";

    [self buildBackground];
    [self buildTopBar];
    [self buildRails];
    [self buildSkinArea];
    [self buildBottomBar];

    // Apply values that may have been set before the view was loaded.
    [self setAccountName:self.pendingAccountName ?: @"Player"
                    mode:self.pendingAccountMode ?: @"Offline"
                  avatar:self.pendingAvatar];

    [self setVersionTitle:self.pendingVersionTitle ?: @"Neko 26.3"
                  version:self.pendingVersion ?: @"26.3"
                   loader:self.pendingLoader ?: @"Fabric"
                     java:self.pendingJava ?: @"Java 25"];

    [self setSkinImage:self.pendingSkinImage ?: [UIImage imageNamed:@"DefaultSkin"]
                   tag:self.pendingSkinTag ?: @"Player"];

    [self setBackgroundImage:self.pendingBackgroundImage ?: [UIImage imageNamed:@"NekoBackground"]];
    [self setJITStatus:self.pendingJITStatus ?: @"JIT"
                active:self.pendingJITActive];
}

- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.scrimLayer.frame = self.view.bounds;
}

- (void)viewDidDisappear:(BOOL)animated {
    [super viewDidDisappear:animated];
}

#pragma mark - Glass UI

- (UIVisualEffectView *)glassPill:(CGFloat)radius {
    UIBlurEffect *effect =
        [UIBlurEffect effectWithStyle:UIBlurEffectStyleSystemUltraThinMaterialDark];

    UIVisualEffectView *view =
        [[UIVisualEffectView alloc] initWithEffect:effect];

    view.translatesAutoresizingMaskIntoConstraints = NO;
    view.layer.cornerRadius = radius;
    view.layer.masksToBounds = YES;
    view.layer.borderWidth = 1.0;
    view.layer.borderColor =
        [[UIColor whiteColor] colorWithAlphaComponent:0.14].CGColor;

    return view;
}

#pragma mark - Background

- (void)buildBackground {
    self.bgView = [[UIImageView alloc] initWithFrame:self.view.bounds];
    self.bgView.autoresizingMask =
        UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
    self.bgView.contentMode = UIViewContentModeScaleAspectFill;
    self.bgView.clipsToBounds = YES;
    self.bgView.image = [UIImage imageNamed:@"NekoBackground"];
    [self.view addSubview:self.bgView];

    self.scrimLayer = [CAGradientLayer layer];
    self.scrimLayer.colors = @[
        (id)[[UIColor blackColor] colorWithAlphaComponent:0.45].CGColor,
        (id)[[UIColor blackColor] colorWithAlphaComponent:0.12].CGColor,
        (id)[[UIColor blackColor] colorWithAlphaComponent:0.65].CGColor
    ];
    self.scrimLayer.locations = @[@0.0, @0.5, @1.0];
    self.scrimLayer.startPoint = CGPointMake(0.5, 0.0);
    self.scrimLayer.endPoint = CGPointMake(0.5, 1.0);
    [self.view.layer addSublayer:self.scrimLayer];
}

#pragma mark - Top Bar

- (void)buildTopBar {
    self.topLeftPill = [self glassPill:20];
    [self.view addSubview:self.topLeftPill];

    UIImageView *logo =
        [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"AppLogo"]];
    logo.translatesAutoresizingMaskIntoConstraints = NO;
    logo.contentMode = UIViewContentModeScaleAspectFit;
    logo.layer.cornerRadius = 6;
    logo.clipsToBounds = YES;

    self.brandLabel = [[UILabel alloc] init];
    self.brandLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.brandLabel.text = @"NEKO CLIENT";
    self.brandLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightHeavy];
    self.brandLabel.textColor = UIColor.whiteColor;
    self.brandLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    self.brandLabel.adjustsFontSizeToFitWidth = YES;
    self.brandLabel.minimumScaleFactor = 0.75;

    self.accountPill = [UIButton buttonWithType:UIButtonTypeCustom];
    self.accountPill.translatesAutoresizingMaskIntoConstraints = NO;
    self.accountPill.backgroundColor =
        [[UIColor whiteColor] colorWithAlphaComponent:0.10];
    self.accountPill.layer.cornerRadius = 14;
    self.accountPill.clipsToBounds = YES;
    self.accountPill.contentEdgeInsets = UIEdgeInsetsMake(4, 6, 4, 6);
    self.accountPill.titleLabel.font =
        [UIFont systemFontOfSize:10.5 weight:UIFontWeightSemibold];
    self.accountPill.titleLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    self.accountPill.titleLabel.adjustsFontSizeToFitWidth = YES;
    self.accountPill.titleLabel.minimumScaleFactor = 0.7;
    [self.accountPill setTitleColor:UIColor.whiteColor
                           forState:UIControlStateNormal];
    [self.accountPill addTarget:self
                         action:@selector(tapAccount:)
               forControlEvents:UIControlEventTouchUpInside];

    [self.topLeftPill.contentView addSubview:logo];
    [self.topLeftPill.contentView addSubview:self.brandLabel];
    [self.topLeftPill.contentView addSubview:self.accountPill];

    self.topRightPill = [self glassPill:20];
    [self.view addSubview:self.topRightPill];

    self.jitBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    self.jitBtn.translatesAutoresizingMaskIntoConstraints = NO;
    self.jitBtn.titleLabel.font =
        [UIFont systemFontOfSize:11 weight:UIFontWeightBold];
    self.jitBtn.contentEdgeInsets = UIEdgeInsetsMake(4, 7, 4, 7);
    [self.topRightPill.contentView addSubview:self.jitBtn];

    UIButton *logsBtn = [self topIcon:@"doc.text" action:@selector(tapLogs:)];
    UIButton *jarBtn = [self topIcon:@"shippingbox" action:@selector(tapJar:)];
    UIButton *reloadBtn = [self topIcon:@"arrow.clockwise" action:@selector(tapReload:)];

    [self.topRightPill.contentView addSubview:logsBtn];
    [self.topRightPill.contentView addSubview:jarBtn];
    [self.topRightPill.contentView addSubview:reloadBtn];

    [NSLayoutConstraint activateConstraints:@[
        [self.topLeftPill.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:12],
        [self.topLeftPill.leadingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.leadingAnchor constant:18],
        [self.topLeftPill.widthAnchor constraintEqualToConstant:240],
        [self.topLeftPill.heightAnchor constraintEqualToConstant:42],

        [logo.leadingAnchor constraintEqualToAnchor:self.topLeftPill.contentView.leadingAnchor constant:10],
        [logo.centerYAnchor constraintEqualToAnchor:self.topLeftPill.contentView.centerYAnchor],
        [logo.widthAnchor constraintEqualToConstant:20],
        [logo.heightAnchor constraintEqualToConstant:20],

        [self.brandLabel.leadingAnchor constraintEqualToAnchor:logo.trailingAnchor constant:6],
        [self.brandLabel.centerYAnchor constraintEqualToAnchor:self.topLeftPill.contentView.centerYAnchor],
        [self.brandLabel.widthAnchor constraintGreaterThanOrEqualToConstant:65],

        [self.accountPill.leadingAnchor constraintEqualToAnchor:self.brandLabel.trailingAnchor constant:7],
        [self.accountPill.trailingAnchor constraintEqualToAnchor:self.topLeftPill.contentView.trailingAnchor constant:-6],
        [self.accountPill.centerYAnchor constraintEqualToAnchor:self.topLeftPill.contentView.centerYAnchor],
        [self.accountPill.heightAnchor constraintEqualToConstant:28],

        [self.topRightPill.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:12],
        [self.topRightPill.trailingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.trailingAnchor constant:-18],
        [self.topRightPill.widthAnchor constraintEqualToConstant:170],
        [self.topRightPill.heightAnchor constraintEqualToConstant:42],

        [self.jitBtn.leadingAnchor constraintEqualToAnchor:self.topRightPill.contentView.leadingAnchor constant:5],
        [self.jitBtn.centerYAnchor constraintEqualToAnchor:self.topRightPill.contentView.centerYAnchor],

        [logsBtn.leadingAnchor constraintEqualToAnchor:self.jitBtn.trailingAnchor constant:1],
        [logsBtn.centerYAnchor constraintEqualToAnchor:self.topRightPill.contentView.centerYAnchor],
        [logsBtn.widthAnchor constraintEqualToConstant:29],
        [logsBtn.heightAnchor constraintEqualToConstant:30],

        [jarBtn.leadingAnchor constraintEqualToAnchor:logsBtn.trailingAnchor constant:1],
        [jarBtn.centerYAnchor constraintEqualToAnchor:self.topRightPill.contentView.centerYAnchor],
        [jarBtn.widthAnchor constraintEqualToConstant:29],
        [jarBtn.heightAnchor constraintEqualToConstant:30],

        [reloadBtn.leadingAnchor constraintEqualToAnchor:jarBtn.trailingAnchor constant:1],
        [reloadBtn.trailingAnchor constraintEqualToAnchor:self.topRightPill.contentView.trailingAnchor constant:-5],
        [reloadBtn.centerYAnchor constraintEqualToAnchor:self.topRightPill.contentView.centerYAnchor],
        [reloadBtn.widthAnchor constraintEqualToConstant:29],
        [reloadBtn.heightAnchor constraintEqualToConstant:30]
    ]];

    [self.brandLabel setContentCompressionResistancePriority:UILayoutPriorityDefaultLow
                                                     forAxis:UILayoutConstraintAxisHorizontal];
    [self.accountPill setContentCompressionResistancePriority:UILayoutPriorityDefaultLow
                                                       forAxis:UILayoutConstraintAxisHorizontal];
}

- (UIButton *)topIcon:(NSString *)symbol action:(SEL)action {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    button.translatesAutoresizingMaskIntoConstraints = NO;
    [button setImage:[UIImage systemImageNamed:symbol] forState:UIControlStateNormal];
    button.tintColor = UIColor.whiteColor;
    [button addTarget:self action:action forControlEvents:UIControlEventTouchUpInside];
    return button;
}

#pragma mark - Rail Buttons

- (UIButton *)railButtonWithTitle:(NSString *)title
                           symbol:(NSString *)symbol
                              key:(NSString *)key
                           action:(SEL)action {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    button.translatesAutoresizingMaskIntoConstraints = NO;
    button.accessibilityIdentifier = key;
    button.layer.cornerRadius = 14;

    UIStackView *stack = [[UIStackView alloc] init];
    stack.axis = UILayoutConstraintAxisVertical;
    stack.alignment = UIStackViewAlignmentCenter;
    stack.spacing = 4;
    stack.userInteractionEnabled = NO;
    stack.translatesAutoresizingMaskIntoConstraints = NO;

    UIImageView *imageView =
        [[UIImageView alloc] initWithImage:[UIImage systemImageNamed:symbol]];
    imageView.tintColor = UIColor.whiteColor;
    imageView.contentMode = UIViewContentModeScaleAspectFit;
    imageView.translatesAutoresizingMaskIntoConstraints = NO;

    [NSLayoutConstraint activateConstraints:@[
        [imageView.widthAnchor constraintEqualToConstant:20],
        [imageView.heightAnchor constraintEqualToConstant:20]
    ]];

    UILabel *label = [[UILabel alloc] init];
    label.text = title;
    label.font = [UIFont systemFontOfSize:10 weight:UIFontWeightMedium];
    label.textColor = [[UIColor whiteColor] colorWithAlphaComponent:0.9];
    label.adjustsFontSizeToFitWidth = YES;
    label.minimumScaleFactor = 0.7;
    label.lineBreakMode = NSLineBreakByTruncatingTail;

    [stack addArrangedSubview:imageView];
    [stack addArrangedSubview:label];
    [button addSubview:stack];

    [NSLayoutConstraint activateConstraints:@[
        [stack.centerXAnchor constraintEqualToAnchor:button.centerXAnchor],
        [stack.centerYAnchor constraintEqualToAnchor:button.centerYAnchor],
        [stack.leadingAnchor constraintGreaterThanOrEqualToAnchor:button.leadingAnchor constant:2],
        [stack.trailingAnchor constraintLessThanOrEqualToAnchor:button.trailingAnchor constant:-2],
        [button.widthAnchor constraintEqualToConstant:58],
        [button.heightAnchor constraintEqualToConstant:54]
    ]];

    [button addTarget:self action:action forControlEvents:UIControlEventTouchUpInside];
    return button;
}

#pragma mark - Rails

- (void)buildRails {
    self.leftRail = [self glassPill:26];
    [self.view addSubview:self.leftRail];

    UIStackView *leftStack = [[UIStackView alloc] init];
    leftStack.axis = UILayoutConstraintAxisVertical;
    leftStack.spacing = 6;
    leftStack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.leftRail.contentView addSubview:leftStack];

    NSArray *leftData = @[
        @[@"Home", @"house", @"home"],
        @[@"Versions", @"square.stack.3d.up", @"versions"],
        @[@"Controls", @"gamecontroller", @"controls"],
        @[@"Accounts", @"person.2", @"accounts"],
        @[@"Settings", @"gearshape", @"settings"]
    ];

    for (NSArray *row in leftData) {
        UIButton *button = [self railButtonWithTitle:row[0]
                                              symbol:row[1]
                                                 key:row[2]
                                              action:@selector(tapLeftRail:)];
        [self.leftButtons addObject:button];
        [leftStack addArrangedSubview:button];
    }

    self.rightRail = [self glassPill:26];
    [self.view addSubview:self.rightRail];

    UIStackView *rightStack = [[UIStackView alloc] init];
    rightStack.axis = UILayoutConstraintAxisVertical;
    rightStack.spacing = 6;
    rightStack.translatesAutoresizingMaskIntoConstraints = NO;
    [self.rightRail.contentView addSubview:rightStack];

    NSArray *rightData = @[
        @[@"Import", @"square.and.arrow.down", @"import"],
        @[@"HUD", @"slider.horizontal.3", @"hud"],
        @[@"Profiles", @"play.rectangle", @"profiles"],
        @[@"Skins", @"tshirt", @"skins"]
    ];

    for (NSArray *row in rightData) {
        UIButton *button = [self railButtonWithTitle:row[0]
                                              symbol:row[1]
                                                 key:row[2]
                                              action:@selector(tapRightRail:)];
        [rightStack addArrangedSubview:button];
    }

    [NSLayoutConstraint activateConstraints:@[
        [self.leftRail.leadingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.leadingAnchor constant:18],
        [self.leftRail.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [leftStack.topAnchor constraintEqualToAnchor:self.leftRail.contentView.topAnchor constant:10],
        [leftStack.bottomAnchor constraintEqualToAnchor:self.leftRail.contentView.bottomAnchor constant:-10],
        [leftStack.leadingAnchor constraintEqualToAnchor:self.leftRail.contentView.leadingAnchor constant:6],
        [leftStack.trailingAnchor constraintEqualToAnchor:self.leftRail.contentView.trailingAnchor constant:-6],

        [self.rightRail.trailingAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.trailingAnchor constant:-18],
        [self.rightRail.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [rightStack.topAnchor constraintEqualToAnchor:self.rightRail.contentView.topAnchor constant:10],
        [rightStack.bottomAnchor constraintEqualToAnchor:self.rightRail.contentView.bottomAnchor constant:-10],
        [rightStack.leadingAnchor constraintEqualToAnchor:self.rightRail.contentView.leadingAnchor constant:6],
        [rightStack.trailingAnchor constraintEqualToAnchor:self.rightRail.contentView.trailingAnchor constant:-6]
    ]];

    [self updateLeftHighlight:@"home"];
}

#pragma mark - Skin Area

- (void)buildSkinArea {
    self.skinView = [[UIImageView alloc] init];
    self.skinView.translatesAutoresizingMaskIntoConstraints = NO;
    self.skinView.contentMode = UIViewContentModeScaleAspectFit;
    self.skinView.layer.magnificationFilter = kCAFilterNearest;
    self.skinView.layer.minificationFilter = kCAFilterNearest;
    self.skinView.image = [UIImage imageNamed:@"DefaultSkin"];
    [self.view addSubview:self.skinView];

    self.skinNameTag = [[UILabel alloc] init];
    self.skinNameTag.translatesAutoresizingMaskIntoConstraints = NO;
    self.skinNameTag.font = [UIFont systemFontOfSize:13 weight:UIFontWeightBold];
    self.skinNameTag.textColor = UIColor.whiteColor;
    self.skinNameTag.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.55];
    self.skinNameTag.layer.cornerRadius = 8;
    self.skinNameTag.clipsToBounds = YES;
    self.skinNameTag.textAlignment = NSTextAlignmentCenter;
    self.skinNameTag.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.skinNameTag];

    [NSLayoutConstraint activateConstraints:@[
        [self.skinView.trailingAnchor constraintEqualToAnchor:self.rightRail.leadingAnchor constant:-20],
        [self.skinView.bottomAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor constant:-98],
        [self.skinView.widthAnchor constraintEqualToConstant:156],
        [self.skinView.heightAnchor constraintEqualToConstant:230],

        [self.skinNameTag.centerXAnchor constraintEqualToAnchor:self.skinView.centerXAnchor],
        [self.skinNameTag.bottomAnchor constraintEqualToAnchor:self.skinView.topAnchor constant:-6],
        [self.skinNameTag.widthAnchor constraintGreaterThanOrEqualToConstant:88],
        [self.skinNameTag.heightAnchor constraintEqualToConstant:24]
    ]];
}

#pragma mark - Bottom Bar

- (void)buildBottomBar {
    self.versionBigLabel = [[UILabel alloc] init];
    self.versionBigLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.versionBigLabel.font = [UIFont systemFontOfSize:28 weight:UIFontWeightHeavy];
    self.versionBigLabel.textColor = UIColor.whiteColor;
    self.versionBigLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    self.versionBigLabel.adjustsFontSizeToFitWidth = YES;
    self.versionBigLabel.minimumScaleFactor = 0.7;
    [self.view addSubview:self.versionBigLabel];

    self.versionChevronBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    self.versionChevronBtn.translatesAutoresizingMaskIntoConstraints = NO;
    [self.versionChevronBtn setImage:[UIImage systemImageNamed:@"chevron.down"]
                            forState:UIControlStateNormal];
    self.versionChevronBtn.tintColor = UIColor.whiteColor;
    self.versionChevronBtn.backgroundColor = [[UIColor whiteColor] colorWithAlphaComponent:0.16];
    self.versionChevronBtn.layer.cornerRadius = 17;
    [self.versionChevronBtn addTarget:self
                               action:@selector(tapVersionPicker:)
                     forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.versionChevronBtn];

    self.versionSettingsBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    self.versionSettingsBtn.translatesAutoresizingMaskIntoConstraints = NO;
    [self.versionSettingsBtn setImage:[UIImage systemImageNamed:@"slider.horizontal.3"]
                             forState:UIControlStateNormal];
    self.versionSettingsBtn.tintColor = UIColor.whiteColor;
    self.versionSettingsBtn.backgroundColor = [[UIColor whiteColor] colorWithAlphaComponent:0.16];
    self.versionSettingsBtn.layer.cornerRadius = 17;
    [self.versionSettingsBtn addTarget:self
                                action:@selector(tapSettingsShortcut:)
                      forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.versionSettingsBtn];

    self.metaLineLabel = [[UILabel alloc] init];
    self.metaLineLabel.translatesAutoresizingMaskIntoConstraints = NO;
    self.metaLineLabel.font = [UIFont systemFontOfSize:12.5 weight:UIFontWeightMedium];
    self.metaLineLabel.textColor = [[UIColor whiteColor] colorWithAlphaComponent:0.82];
    self.metaLineLabel.numberOfLines = 1;
    self.metaLineLabel.adjustsFontSizeToFitWidth = YES;
    self.metaLineLabel.minimumScaleFactor = 0.7;
    self.metaLineLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    [self.view addSubview:self.metaLineLabel];

    self.playBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    self.playBtn.translatesAutoresizingMaskIntoConstraints = NO;
    [self.playBtn setTitle:@"▶  PLAY" forState:UIControlStateNormal];
    self.playBtn.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    [self.playBtn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    self.playBtn.backgroundColor = NekoPlayPurple();
    self.playBtn.layer.cornerRadius = 26;
    self.playBtn.layer.shadowColor = NekoPlayPurple().CGColor;
    self.playBtn.layer.shadowOpacity = 0.5;
    self.playBtn.layer.shadowRadius = 14;
    self.playBtn.layer.shadowOffset = CGSizeMake(0, 6);
    [self.playBtn addTarget:self action:@selector(tapPlay:)
           forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:self.playBtn];

    [NSLayoutConstraint activateConstraints:@[
        [self.versionBigLabel.leadingAnchor constraintEqualToAnchor:self.leftRail.trailingAnchor constant:20],
        [self.versionBigLabel.bottomAnchor constraintEqualToAnchor:self.metaLineLabel.topAnchor constant:-4],
        [self.versionBigLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.versionChevronBtn.leadingAnchor constant:-8],

        [self.versionChevronBtn.leadingAnchor constraintEqualToAnchor:self.versionBigLabel.trailingAnchor constant:8],
        [self.versionChevronBtn.centerYAnchor constraintEqualToAnchor:self.versionBigLabel.centerYAnchor],
        [self.versionChevronBtn.widthAnchor constraintEqualToConstant:34],
        [self.versionChevronBtn.heightAnchor constraintEqualToConstant:34],

        [self.versionSettingsBtn.leadingAnchor constraintEqualToAnchor:self.versionChevronBtn.trailingAnchor constant:6],
        [self.versionSettingsBtn.centerYAnchor constraintEqualToAnchor:self.versionBigLabel.centerYAnchor],
        [self.versionSettingsBtn.widthAnchor constraintEqualToConstant:34],
        [self.versionSettingsBtn.heightAnchor constraintEqualToConstant:34],

        [self.metaLineLabel.leadingAnchor constraintEqualToAnchor:self.versionBigLabel.leadingAnchor],
        [self.metaLineLabel.bottomAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor constant:-20],
        [self.metaLineLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.playBtn.leadingAnchor constant:-12],

        [self.playBtn.trailingAnchor constraintEqualToAnchor:self.rightRail.leadingAnchor constant:-20],
        [self.playBtn.bottomAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.bottomAnchor constant:-18],
        [self.playBtn.widthAnchor constraintEqualToConstant:196],
        [self.playBtn.heightAnchor constraintEqualToConstant:52]
    ]];
}

#pragma mark - Left Navigation

- (void)updateLeftHighlight:(NSString *)key {
    self.selectedLeftKey = key;

    for (UIButton *button in self.leftButtons) {
        BOOL active = [button.accessibilityIdentifier isEqualToString:key];
        button.backgroundColor = active ? NekoRailActiveTint() : UIColor.clearColor;
        button.layer.borderWidth = active ? 1.0 : 0.0;
        button.layer.borderColor = active
            ? [[UIColor whiteColor] colorWithAlphaComponent:0.28].CGColor
            : UIColor.clearColor.CGColor;
    }
}

- (void)tapLeftRail:(UIButton *)sender {
    NSString *key = sender.accessibilityIdentifier ?: @"";

    if ([key isEqualToString:@"accounts"]) {
        if (self.onAccountTap) self.onAccountTap(sender);
        return;
    }

    [self updateLeftHighlight:key];
    if (self.onLeftTabSelect) self.onLeftTabSelect(key, sender);
}

#pragma mark - Right Navigation

- (void)tapRightRail:(UIButton *)sender {
    if (self.onRightAction) {
        self.onRightAction(sender.accessibilityIdentifier ?: @"", sender);
    }
}

#pragma mark - Top Actions

- (void)tapAccount:(UIButton *)sender {
    if (self.onAccountTap) self.onAccountTap(sender);
}

- (void)tapLogs:(UIButton *)sender {
    if (self.onRightAction) self.onRightAction(@"logs", sender);
}

- (void)tapJar:(UIButton *)sender {
    if (self.onRightAction) self.onRightAction(@"import", sender);
}

- (void)tapReload:(UIButton *)sender {
    if (self.onRightAction) self.onRightAction(@"reload", sender);
}

#pragma mark - Version Actions

- (void)tapVersionPicker:(UIButton *)sender {
    if (self.onVersionPickerTap) self.onVersionPickerTap(sender);
}

- (void)tapSettingsShortcut:(UIButton *)sender {
    [self updateLeftHighlight:@"settings"];
    if (self.onLeftTabSelect) self.onLeftTabSelect(@"settings", sender);
}

#pragma mark - Play

- (void)tapPlay:(UIButton *)sender {
    if (self.onPlayTap) self.onPlayTap(sender);
}

#pragma mark - Public Setters

- (void)setAccountName:(NSString *)name
                  mode:(NSString *)mode
                avatar:(nullable UIImage *)avatar {
    self.pendingAccountName = name.length ? name : @"Guest";
    self.pendingAccountMode = mode.length ? mode : @"Offline";
    self.pendingAvatar = avatar;

    if (!self.isViewLoaded || !self.accountPill) return;

    NSString *title = [NSString stringWithFormat:@"%@  %@", self.pendingAccountName, self.pendingAccountMode];
    [self.accountPill setTitle:title forState:UIControlStateNormal];

    if (avatar) {
        UIGraphicsImageRenderer *renderer =
            [[UIGraphicsImageRenderer alloc] initWithSize:CGSizeMake(20, 20)];

        UIImage *roundImage = [renderer imageWithActions:^(UIGraphicsImageRendererContext *ctx) {
            CGRect rect = CGRectMake(0, 0, 20, 20);
            [[UIBezierPath bezierPathWithOvalInRect:rect] addClip];
            [avatar drawInRect:rect];
        }];

        [self.accountPill setImage:[roundImage imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal]
                          forState:UIControlStateNormal];
        self.accountPill.imageView.contentMode = UIViewContentModeScaleAspectFit;
    } else {
        [self.accountPill setImage:nil forState:UIControlStateNormal];
    }

    self.skinNameTag.text = [NSString stringWithFormat:@"  %@  ", self.pendingAccountName];
}

- (void)setVersionTitle:(NSString *)title
                version:(NSString *)ver
                 loader:(NSString *)loader
                   java:(NSString *)java {
    self.pendingVersionTitle = title.length ? title : @"Neko Client";
    self.pendingVersion = ver ?: @"";
    self.pendingLoader = loader ?: @"";
    self.pendingJava = java ?: @"";

    if (!self.isViewLoaded || !self.versionBigLabel) return;

    self.versionBigLabel.text = self.pendingVersionTitle;
    self.metaLineLabel.text = [NSString stringWithFormat:@"%@   |   %@   |   %@",
                               self.pendingVersion, self.pendingLoader, self.pendingJava];
}

- (void)setSkinImage:(nullable UIImage *)skinImage
                 tag:(NSString *)tag {
    self.pendingSkinImage = skinImage;
    self.pendingSkinTag = tag.length ? tag : @"Player";

    if (!self.isViewLoaded || !self.skinView) return;

    self.skinView.image = skinImage ?: [UIImage imageNamed:@"DefaultSkin"];
    self.skinNameTag.text = [NSString stringWithFormat:@"  %@  ", self.pendingSkinTag];
}

- (void)setBackgroundImage:(nullable UIImage *)image {
    self.pendingBackgroundImage = image;

    if (!self.isViewLoaded || !self.bgView) return;
    self.bgView.image = image ?: [UIImage imageNamed:@"NekoBackground"];
}

- (void)setJITStatus:(NSString *)status
              active:(BOOL)active {
    self.pendingJITStatus = status.length ? status : @"JIT";
    self.pendingJITActive = active;

    if (!self.isViewLoaded || !self.jitBtn) return;

    [self.jitBtn setTitle:self.pendingJITStatus forState:UIControlStateNormal];
    [self.jitBtn setTitleColor:(active ? UIColor.systemGreenColor : UIColor.systemYellowColor)
                      forState:UIControlStateNormal];
}

@end
