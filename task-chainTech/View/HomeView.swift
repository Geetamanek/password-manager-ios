import SwiftUI
import CoreData

struct HomeView: View {
    @Environment(\.managedObjectContext) private var ctx
    @EnvironmentObject private var persistence: PersistenceController
    @StateObject private var vm: HomeViewModel

    private let bgColor = Color(hex: "F3F5FA")

    init() {
        let context = PersistenceController.shared.container.viewContext
        _vm = StateObject(wrappedValue: HomeViewModel(context: context))
    }

    var body: some View {
        ZStack(alignment: .bottomTrailing) {
            bgColor.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Spacer().frame(height: 100)
                    
                    ForEach(vm.items) { item in
                        Button {
                            vm.selected = item
                            vm.showDetail = true
                        } label: {
                            CredentialRowView(title: item.accountName)
                        }
                        .buttonStyle(.plain)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 120)
            }

            headerView
            addButton
        }
        .sheet(isPresented: $vm.showAdd, onDismiss: vm.fetch) {
            AddEditSheetView(vm: AddEditViewModel(context: ctx))
        }
        .sheet(isPresented: $vm.showDetail, onDismiss: vm.fetch) {
            if let selected = vm.selected {
                DetailSheetView(
                    vm: DetailViewModel(item: selected),
                    onEdit: {
                        vm.showDetail = false
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                            vm.showEdit = true
                        }
                    },
                    onDelete: { vm.delete(selected) }
                )
            }
        }
        .sheet(isPresented: $vm.showEdit, onDismiss: vm.fetch) {
            if let selected = vm.selected {
                AddEditSheetView(vm: AddEditViewModel(context: ctx, editing: selected))
            }
        }
    }

    // MARK: - Components

    private var headerView: some View {
        VStack {
            HStack {
                Text("Password Manager")
                    .font(.system(size: 18, weight: .semibold))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, 24)
                Spacer()
            }
            .padding(.top, 40)
            
            Divider()
                .background(Color(hex: "E8E8E8"))
                .padding(.top, 15)
                .padding(.bottom, 25)

            Spacer()
        }
        .allowsHitTesting(false)
    }

    private var addButton: some View {
        Button {
            vm.showAdd = true
        } label: {
            Image("ic_plus")
                .frame(width: 60, height: 60)
                .background(Color(hex: "3F7DE3"))
                .foregroundColor(.white)
                .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .padding(.trailing, 30)
        .padding(.bottom, 30)
    }
}
