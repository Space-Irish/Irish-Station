import { Button, Dropdown, Input, LabeledList, NumberInput, Section, Stack } from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';
import { AccessList, AccessRegion } from './common/AccessList';

type Component = {
  ref: string;
  name: string;
  component_id: string;
  integrity: number;
  programmed: boolean;
};

type Setting = {
  key: string;
  value: number | string;
};

type Data = {
  components: Component[];
  selected_ref: string;
  selected_name: string;
  selected_id: string;
  selected_integrity: number;
  is_memory: boolean;
  memory_target: string;
  component_ids: string[];
  settings: Setting[];
  access_mode: string;
  selected_accesses: number[];
  regions: AccessRegion[];
};

const numericSettings = new Set([
  'voltage',
  'max_load',
  'trip_load',
  'cycle_rate',
  'speed_limit',
  'sensitivity',
  'target_temperature',
  'priority',
]);

export const MachineryEncoder = () => {
  const { act, data } = useBackend<Data>();
  const components = data.components || [];
  const settings = data.settings || [];
  const isAccess = data.selected_id === 'access' || (data.is_memory && data.memory_target === 'access');
  return (
    <Window width={760} height={520}>
      <Window.Content>
        <Stack fill>
          <Stack.Item width="31%">
            <Section fill scrollable title="Programming modes">
              {components.map((component) => (
                <Button
                  fluid
                  key={component.ref}
                  icon={component.integrity === 2 ? 'microchip' : 'exclamation-triangle'}
                  color={component.integrity === 0 ? 'bad' : undefined}
                  selected={data.selected_ref === component.ref}
                  onClick={() => act('select_component', { ref: component.ref })}
                >
                  {component.name}
                  {component.programmed ? ' • local firmware' : ''}
                </Button>
              ))}
            </Section>
          </Stack.Item>
          <Stack.Item grow>
            <Section fill scrollable title={data.selected_name || 'Select a component'}>
              <LabeledList>
                <LabeledList.Item label="Condition">
                  {data.selected_integrity === 2 ? 'Intact' : data.selected_integrity === 1 ? 'Damaged' : 'Destroyed'}
                </LabeledList.Item>
                {data.is_memory && (
                  <LabeledList.Item label="Memory defaults for">
                    <Dropdown
                      options={data.component_ids || []}
                      selected={data.memory_target}
                      onSelected={(value) => act('select_memory_target', { component_id: value })}
                    />
                  </LabeledList.Item>
                )}
                {settings.map((setting) => (
                  <LabeledList.Item key={setting.key} label={setting.key}>
                    {numericSettings.has(setting.key) ? (
                      <NumberInput
                        value={Number(setting.value)}
                        minValue={0}
                        maxValue={1000000}
                        step={setting.key === 'voltage' ? 1 : 10}
                        onChange={(value) => act('set_number', { setting: setting.key, value })}
                      />
                    ) : (
                      <Input
                        value={String(setting.value)}
                        onChange={(value) => act('set_text', { setting: setting.key, value })}
                      />
                    )}
                  </LabeledList.Item>
                ))}
              </LabeledList>
              {!data.is_memory && (
                <Button color="bad" icon="eraser" onClick={() => act('clear_firmware')}>
                  Clear local firmware and use memory defaults
                </Button>
              )}
              {isAccess && <AccessSettings />}
              {!settings.length && !isAccess && 'This component has no programmable settings yet.'}
            </Section>
          </Stack.Item>
        </Stack>
      </Window.Content>
    </Window>
  );
};

const AccessSettings = () => {
  const { act, data } = useBackend<Data>();
  return (
    <Section title="Access scanner settings">
      <Stack mb={1}>
        <Button.Checkbox checked={data.access_mode === 'one'} onClick={() => act('set_access_mode', { mode: 'one' })}>
          Any listed access
        </Button.Checkbox>
        <Button.Checkbox checked={data.access_mode !== 'one'} onClick={() => act('set_access_mode', { mode: 'all' })}>
          All listed accesses
        </Button.Checkbox>
      </Stack>
      <AccessList
        accesses={data.regions || []}
        selectedList={data.selected_accesses || []}
        grantableList={[]}
        accessMod={(access) => act('toggle_access', { access })}
        grantAll={() => act('grant_all_access')}
        denyAll={() => act('clear_all_access')}
        grantDep={() => null}
        denyDep={() => null}
      />
    </Section>
  );
};
