import SwiftUI

struct AddEditSheetView: View {
    @Environment(\.dismiss) private var dismiss
    @ObservedObject var vm: AddEditViewModel

    @State private var showAlert = false
    @State private var alertMessage = ""

    private let fieldBorderColor = Color(hex: "CBCBCB")
    private let backgroundColor = Color(hex: "F9F9F9")

    var body: some View {
        VStack(spacing: 16) {
            Spacer(minLength: 15)

            inputFields

            PasswordStrengthBar(password: vm.password)

            if let error = vm.error {
                Text(error)
                    .foregroundColor(.red)
                    .font(.footnote)
            }

            Button(vm.isEditing ? "Save Changes" : "Add New Account") {
                handleSaveTap()
            }
            .padding(.top, 24)
            .buttonStyle(PrimaryButtonStyle())

            Button("Generate Strong Password") {
                vm.password = PasswordGenerator.generate()
            }
            .frame(maxWidth: .infinity)
        }
        .padding(20)
        .presentationDetents([.height(400), .medium])
        .background(backgroundColor.ignoresSafeArea())
        .alert("Missing Information", isPresented: $showAlert) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(alertMessage)
        }
    }

    // MARK: - Components

    private var inputFields: some View {
        Group {
            formField(title: "Account Name", text: $vm.accountName, contentType: .organizationName)
            formField(title: "Username / Email", text: $vm.username, contentType: .username)
            formSecureField(title: "Password", text: $vm.password, contentType: .password)
        }
    }

    private func formField(title: String, text: Binding<String>, contentType: UITextContentType) -> some View {
        TextField(title, text: text)
            .textContentType(contentType)
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(fieldBorderColor, lineWidth: 1)
            )
    }

    private func formSecureField(title: String, text: Binding<String>, contentType: UITextContentType) -> some View {
        SecureField(title, text: text)
            .textContentType(contentType)
            .padding()
            .background(Color.white)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(fieldBorderColor, lineWidth: 1)
            )
    }

    // MARK: - Actions

    private func handleSaveTap() {
        // Trim spaces so "   " counts as empty
        let account = vm.accountName.trimmingCharacters(in: .whitespacesAndNewlines)
        let user = vm.username.trimmingCharacters(in: .whitespacesAndNewlines)
        let pass = vm.password.trimmingCharacters(in: .whitespacesAndNewlines)

        if account.isEmpty {
            alertMessage = "Please enter an Account Name."
            showAlert = true
            return
        }
        if user.isEmpty {
            alertMessage = "Please enter a Username or Email."
            showAlert = true
            return
        }
        if pass.isEmpty {
            alertMessage = "Please enter a Password."
            showAlert = true
            return
        }

        vm.save()
        dismiss()
    }
}

// MARK: - Password Generator

enum PasswordGenerator {
    static func generate(length: Int = 16) -> String {
        let characters = Array("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*()_-+=[]{}|;:,.<>?")
        return String((0..<length).compactMap { _ in characters.randomElement() })
    }
}
