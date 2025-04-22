//
//  HomeTableViewCell.swift
//  BookXpert
//
//  Created by chetu on 21/04/25.
//

import UIKit

class HomeTableViewCell: UITableViewCell {

    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblD: UILabel!
    @IBOutlet weak var viewBackground: UIView!    
    @IBOutlet weak var lbldataCapacity: UILabel!
    @IBOutlet weak var lblstrapColor: UILabel!
    @IBOutlet weak var lblhardiskSize: UILabel!
    @IBOutlet weak var lblcpumodel: UILabel!
    @IBOutlet weak var lbldataGEneration: UILabel!
    @IBOutlet weak var lbldataprice: UILabel!
    @IBOutlet weak var lbldataColor: UILabel!
    @IBOutlet weak var lblcaseSize: UILabel!
    @IBOutlet weak var lblyear: UILabel!
    @IBOutlet weak var lblCapacityGb: UILabel!
    @IBOutlet weak var lblScreenSize: UILabel!
    @IBOutlet weak var lblColor: UILabel!
    @IBOutlet weak var lblDescripthin: UILabel!
    @IBOutlet weak var lblPrice: UILabel!
    @IBOutlet weak var lblGeneration: UILabel!
    @IBOutlet weak var lblCapacity: UILabel!
    
    var onButtonTapped: (() -> Void)?

    override func awakeFromNib() {
        super.awakeFromNib()
        viewBackground.isHidden = true
    }

    @IBAction func expandBtn(_ sender: Any) {
        onButtonTapped?()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
}


