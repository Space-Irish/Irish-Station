import { Box, Button, LabeledList, Section, Stack } from 'tgui-core/components';

import { useBackend } from '../backend';
import { Window } from '../layouts';

export const Wires = (props) => {
  const { act, data } = useBackend();

  const wires = data.wires || [];
  const statuses = data.status || [];
  const moduleWires = data.moduleWires || [];
  const dynamicHeight = Math.min(
    620,
    56 +
      wires.length * 23 +
      (statuses.length ? 15 + statuses.length * 17 : 0) +
      (moduleWires.length ? 40 + moduleWires.length * 25 : 0)
  );

  return (
    <Window width={moduleWires.length ? 410 : 350} height={dynamicHeight}>
      <Window.Content>
        <Stack fill vertical>
          <Stack.Item grow>
            <Section fill scrollable>
              <LabeledList>
                {wires.map((wire) => (
                  <LabeledList.Item
                    key={wire.seen_color}
                    className="candystripe"
                    label={wire.color_name}
                    labelColor={wire.seen_color}
                    color={wire.seen_color}
                    buttons={
                      <>
                        <Button
                          content={wire.cut ? 'Mend' : 'Cut'}
                          onClick={() =>
                            act('cut', {
                              wire: wire.color,
                            })
                          }
                        />
                        <Button
                          content="Pulse"
                          onClick={() =>
                            act('pulse', {
                              wire: wire.color,
                            })
                          }
                        />
                        <Button
                          content={wire.attached ? 'Detach' : 'Attach'}
                          onClick={() =>
                            act('attach', {
                              wire: wire.color,
                            })
                          }
                        />
                      </>
                    }
                  >
                    {!!wire.wire && <i>({wire.wire})</i>}
                  </LabeledList.Item>
                ))}
              </LabeledList>
              {!!moduleWires.length && (
                <Section title="Module wires">
                  <LabeledList>
                    {moduleWires.map((lead) => (
                      <LabeledList.Item
                        key={lead.id}
                        label={lead.name}
                        color={lead.cut ? 'bad' : 'good'}
                        buttons={
                          <Button
                            icon={lead.cut ? 'link' : 'cut'}
                            content={lead.cut ? 'Mend' : 'Cut'}
                            onClick={() => act('cut_module', { id: lead.id })}
                          />
                        }
                      >
                        {lead.cut ? 'Disconnected' : 'Connected'}
                      </LabeledList.Item>
                    ))}
                  </LabeledList>
                </Section>
              )}
            </Section>
          </Stack.Item>
          {!!statuses.length && (
            <Stack.Item>
              <Section>
                {statuses.map((status) => (
                  <Box key={status} color="lightgray">
                    {status}
                  </Box>
                ))}
              </Section>
            </Stack.Item>
          )}
        </Stack>
      </Window.Content>
    </Window>
  );
};
