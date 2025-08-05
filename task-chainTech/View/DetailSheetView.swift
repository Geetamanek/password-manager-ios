import SwiftUI

struct DetailSheetView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var vm: DetailViewModel
    var onEdit: () -> Void
    var onDelete: () -> Void
    
    var body: some View {
        VStack() {
            
            
            Text("Account Details")
                .font(.system(size: 18, weight: .semibold)) // custom size
                .foregroundColor(Color(hex: "3F7DE3"))
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .padding(.vertical, 27)
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Account Type")
                    .font(.system(size: 12, weight: .medium)) // custom size
                    .foregroundColor(Color(hex: "CCCCCC"))
                
                Text(vm.item.accountName)
                    .font(.system(size: 16, weight: .semibold)) // custom size
                    .foregroundColor(Color(hex: "333333"))
                    .padding(.bottom, 27)
                
                Text("Username/ Email")
                    .font(.system(size: 12, weight: .medium)) // custom size
                    .foregroundColor(Color(hex: "CCCCCC"))
                    .padding(.top, 6)
                Text(vm.item.username)
                    .font(.system(size: 16, weight: .semibold)) // custom size
                    .foregroundColor(Color(hex: "333333"))
                    .padding(.bottom, 27)
                
                Text("Password")
                    .font(.system(size: 12, weight: .medium)) // custom size
                    .foregroundColor(Color(hex: "CCCCCC"))
                
                
                HStack {
                    Text(vm.revealed ? vm.password : vm.masked)
                        .font(.system(size: 16, weight: .semibold)) // custom size
                        .foregroundColor(Color(hex: "333333"))
                        .textSelection(.enabled)
                    Spacer()
                    Button {
                        vm.revealed.toggle()
                    } label: {
                        Image(systemName: vm.revealed ? "eye" : "eye.slash")
                            .font(.system(size: 14))
                            .foregroundStyle(.black)
                    }
                }
            }  .padding(.horizontal, 20)
                .frame(maxWidth: .infinity, alignment: .leading)
            
            Spacer()
            
            HStack(spacing: 16) {
                Button("Edit", action: onEdit)
                    .frame(maxWidth: .infinity, minHeight: 44)
                    .background(Color(hex: "2C2C2C"))
                    .foregroundColor(.white)
                    .cornerRadius(20)
                    .font(.system(size: 15, weight: .semibold))
                
                Button("Delete", role: .destructive) {
                    onDelete()
                    dismiss()
                }
                .frame(maxWidth: .infinity, minHeight: 44)
                .background(Color(hex: "F04646"))
                .foregroundColor(.white)
                .cornerRadius(20)
                .font(.system(size: 15, weight: .semibold))
            }  .padding(.horizontal, 20)
        } .background(Color(hex: "F9F9F9").ignoresSafeArea())
        
            .presentationDetents([.height(380), .medium])
    }
}
