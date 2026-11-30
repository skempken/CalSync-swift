import SwiftUI

/// Settings view for exclusion rules.
struct RulesSettingsView: View {
    @EnvironmentObject var settingsStore: SettingsStore

    var body: some View {
        Form {
            Section {
                ForEach($settingsStore.exclusionRules) { $rule in
                    HStack {
                        Picker("Field", selection: $rule.field) {
                            ForEach(ExclusionRule.Field.allCases) { field in
                                Text(field.displayName).tag(field)
                            }
                        }
                        .labelsHidden()
                        .fixedSize()

                        Text("contains")
                            .foregroundStyle(.secondary)

                        TextField("Text", text: $rule.text)
                            .labelsHidden()

                        Button {
                            settingsStore.exclusionRules.removeAll { $0.id == rule.id }
                        } label: {
                            Image(systemName: "minus.circle")
                        }
                        .buttonStyle(.borderless)
                        .help("Remove rule")
                    }
                }

                Button("Add Rule") {
                    settingsStore.exclusionRules.append(ExclusionRule())
                }
            } header: {
                Text("Exclusion Rules")
            } footer: {
                Text("Events matching any rule are not synced. Existing placeholders for them are removed on the next sync. Matching ignores case.")
                    .foregroundStyle(.secondary)
            }
        }
        .formStyle(.grouped)
    }
}

#Preview {
    RulesSettingsView()
        .environmentObject(SettingsStore())
}
