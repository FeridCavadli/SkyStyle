//
//  HomeController.swift
//  SkyStyle
//
//  Created by Ferid on 26.02.26.
//

import UIKit


enum HomeSection: Int {
    case location
    case temperature
    case weatherdetail
    case recommendation
}

enum WeatherDetailCellType {
    case humidity
    case wind
    case feelsLike
    case pressure
}

class HomeController: BaseController {

    let locationVM = PermitLocationVM()
    let vm: HomeVM

    init(vm: HomeVM) {
        self.vm = vm
        super.init(nibName: nil, bundle: nil)
    }

    @MainActor required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    let weatherDetailsType: [WeatherDetailCellType] = [
        .humidity,.wind,.feelsLike,.pressure
    ]

    private lazy var collection: UICollectionView = {
        let collection = UICollectionView(
            frame: .zero,
            collectionViewLayout: createLayout()
        )
        collection.delegate = self
        collection.dataSource = self
        collection.translatesAutoresizingMaskIntoConstraints = false
        collection
            .register(
                LocationCell.self,
                forCellWithReuseIdentifier: LocationCell.identifier)
        collection
            .register(
                TemperatureCell.self,
                forCellWithReuseIdentifier: TemperatureCell
                    .identifier)
        collection
            .register(
                WeatherDetailCell.self,
                forCellWithReuseIdentifier: WeatherDetailCell
                    .identifier)
        collection
            .register(
                RecommendationCell.self,
                forCellWithReuseIdentifier: RecommendationCell
                    .identifier)
        return collection
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        collection.backgroundColor = .clear

        let gradient = CAGradientLayer()
        gradient.frame = view.bounds
        gradient.colors = [
            UIColor.homeScreenDarkOrange.cgColor,
            UIColor.homeScreenLightOrange.cgColor
        ]

        gradient.startPoint = CGPoint(x: 0.5, y: 0)
        gradient.endPoint = CGPoint(x: 0.5, y: 1)

        view.layer.insertSublayer(gradient, at: 0)


    }

    override func configureViewModel() {
        locationVM.getLocation()
        vm.success = { [weak self] in
                self?.collection.reloadData()
            }
            vm.failure = { error in
                print(error)
            }

            locationVM.onLocationRecieved = { [weak self] lat, lon in
                guard let self else { return }

                self.vm.fetchWeather(lat: lat, lon: lon)
                self.vm.currentWeatherRequest()
            }


    }

    override func configureUI() {
        view.addSubview(collection)
    }

    override func configureConstraints() {
        NSLayoutConstraint.activate([
        collection.topAnchor
            .constraint(equalTo: view.topAnchor),
        collection.bottomAnchor.constraint(equalTo: view.bottomAnchor),
        collection.leadingAnchor.constraint(equalTo: view.leadingAnchor),
        collection.trailingAnchor.constraint(equalTo: view.trailingAnchor),
        ])
    }
}
extension HomeController {
    func createLayout() -> UICollectionViewLayout {
        return UICollectionViewCompositionalLayout {
 sectionIndex,
 env in
            guard let section = HomeSection(rawValue: sectionIndex) else { return nil}

            switch section {
            case .location:
                let itemSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(1),
                    heightDimension: .absolute(96)
                )
                let item = NSCollectionLayoutItem(layoutSize: itemSize)

                let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(96))
                let group = NSCollectionLayoutGroup.horizontal(
                    layoutSize: groupSize,
                    subitems: [item]
                )

                let section = NSCollectionLayoutSection(group: group)
//                section.contentInsets = .init(top: 0, leading: 24, bottom: 0, trailing: 24)
                return section
            case .temperature:
                let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(252))
                let item = NSCollectionLayoutItem(layoutSize: itemSize)

                let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(252))
                let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])

                let section = NSCollectionLayoutSection(group: group)
                section.contentInsets = .init(top: 0, leading: 24, bottom: 0, trailing: 24)
                return section
            case .weatherdetail:
                let itemSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(0.5),
                    heightDimension: .absolute(105)
                )
                let item = NSCollectionLayoutItem(layoutSize: itemSize)
                let groupSize = NSCollectionLayoutSize(
                    widthDimension: .fractionalWidth(1.0),
                    heightDimension: .absolute(105)
                )
                let group = NSCollectionLayoutGroup.horizontal(
                    layoutSize: groupSize,
                    subitems: [item, item]
                )
                group.interItemSpacing = .fixed(16)
                let section = NSCollectionLayoutSection(group: group)
                section.contentInsets = .init(
                    top: 0,
                    leading: 24,
                    bottom: 28,
                    trailing: 24
                )
                section.interGroupSpacing = 20
                return section
            case .recommendation:
                let itemSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(126))
                let item = NSCollectionLayoutItem(layoutSize: itemSize)

                let groupSize = NSCollectionLayoutSize(widthDimension: .fractionalWidth(1), heightDimension: .absolute(126))
                let group = NSCollectionLayoutGroup.vertical(layoutSize: groupSize, subitems: [item])

                let section = NSCollectionLayoutSection(group: group)
                section.contentInsets = .init(top: 0, leading: 24, bottom: 0, trailing: 24)
                return section
            }
        }
    }
}



extension HomeController: UICollectionViewDelegate, UICollectionViewDataSource {

    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 4
    }
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        guard let section = HomeSection(rawValue: section) else {
            return 0
        }
        switch section {
        case .location:
            return 1
        case .temperature:
            return 1
        case .weatherdetail:
            return 4
        case .recommendation:
            return 1
        }

    }

    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let section = HomeSection(rawValue: indexPath.section) else {
            return UICollectionViewCell()
        }

        switch section {
        case .location:
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: LocationCell.identifier,
                for: indexPath
            ) as! LocationCell
            if let model = vm.currentWeatherData {
                cell.configure(model: model)
            }
            return cell
        case .temperature:
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: TemperatureCell.identifier,
                for: indexPath
            ) as! TemperatureCell
            if let model = vm.currentWeatherData {
               cell.configure(model: model)
            }

            return cell
        case .weatherdetail:
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: WeatherDetailCell.identifier,
                for: indexPath
            ) as! WeatherDetailCell
            if let model = vm.currentWeatherData {
                cell.configure(
                        model: model,
                        type: weatherDetailsType[indexPath.row]
                    )
            }
            return cell
        case .recommendation:
            let cell = collectionView.dequeueReusableCell(
                withReuseIdentifier: RecommendationCell.identifier,
                for: indexPath
            ) as! RecommendationCell

            return cell
        }
    }
}
