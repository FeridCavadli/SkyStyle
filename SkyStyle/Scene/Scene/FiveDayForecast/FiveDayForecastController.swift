//
//  ForecastViewController.swift
//  SkyStyle
//
//  Created by Ferid on 06.03.26.
//

import UIKit



class FiveDayForecastController: BaseController {

    let vm = FiveDayForecastVM()
    let locationVM = PermitLocationVM()

    private lazy var collection: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical

        let c = UICollectionView(
            frame: .zero,
            collectionViewLayout: layout
        )

        c.delegate = self
        c.dataSource = self
        c.backgroundColor = .white
        c.register(FiveDaysForecastCell.self,
                   forCellWithReuseIdentifier: FiveDaysForecastCell.identifier)
        c.translatesAutoresizingMaskIntoConstraints = false
        return c
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
//        view.backgroundColor = .white
        navigationController?.navigationBar.titleTextAttributes = [
            .foregroundColor: UIColor.white
        ]
        collection.backgroundColor = .darkSlate
        view.backgroundColor = .darkSlate
    }

    override func configureViewModel() {

        locationVM.getLocation()

        locationVM.onLocationRecieved = { [self] lat, lon in
            self.vm.fetchWeather(lat: lat, lon: lon)
            self.vm.forecastWeatherRequest()
        }

        vm.success = {
            self.collection.reloadData()
        }
        vm.failure = { error in
            print(error)
        }
    }

    override func configureConstraints() {
        view.addSubview(collection)

        NSLayoutConstraint.activate([
            collection.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 24),
            collection.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collection.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collection.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}

extension FiveDayForecastController: UICollectionViewDelegate,
                                     UICollectionViewDataSource,
                                     UICollectionViewDelegateFlowLayout {

    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        return vm.dailyForecast.count
    }

    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {

        let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: FiveDaysForecastCell.identifier,
            for: indexPath
        ) as! FiveDaysForecastCell

        let model = vm.dailyForecast
        cell.configureCell(model: model[indexPath.row])
        return cell
    }

    func collectionView(_ collectionView: UICollectionView,
                        layout collectionViewLayout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {

        return .init(width: collection.frame.width - 32, height: 80)
    }

}
