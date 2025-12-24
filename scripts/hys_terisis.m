%% calculating area of hysteris loop
function area_hysterisis=hys_terisis(working_dataset)
% working_dataset=data_set(1);
no_cycles=length(working_dataset.indi_ces.stop_decompression);
for i=1:no_cycles-1
    range_compression=working_dataset.indi_ces.stop_compression(i):working_dataset.indi_ces.start_decompression(i);
    area_compression(i)=trapz(working_dataset.data.displacement(range_compression),working_dataset.data.force_N(range_compression));
    range_decompression=working_dataset.indi_ces.start_decompression(i):working_dataset.indi_ces.stop_compression(i+1);
    area_decompression(i)=trapz(working_dataset.data.displacement(range_decompression),working_dataset.data.force_N(range_decompression));
    maxstrain(i)=max(working_dataset.data.strain(working_dataset.indi_ces.stop_compression(i):working_dataset.indi_ces.stop_compression(i+1)));
    minstrain(i)=min(working_dataset.data.strain(working_dataset.indi_ces.stop_compression(i):working_dataset.indi_ces.stop_compression(i+1)));
end
i=i+1
 range_compression=working_dataset.indi_ces.stop_compression(i):working_dataset.indi_ces.start_decompression(i);
 area_compression(i)=trapz(working_dataset.data.displacement(range_compression),working_dataset.data.force_N(range_compression));
 area_decompression(i)=trapz(working_dataset.data.displacement(working_dataset.indi_ces.start_decompression(i):end),working_dataset.data.force_N(working_dataset.indi_ces.start_decompression(i):end));
 maxstrain(i)=max(working_dataset.data.strain(working_dataset.indi_ces.stop_compression(i):end));
 minstrain(i)=min(working_dataset.data.strain(working_dataset.indi_ces.stop_compression(i):end));
%% return value assignment
area_hysterisis.hysterisis=area_compression+area_decompression;
area_hysterisis.compression= area_compression;
area_hysterisis.decompression=area_decompression;
area_hysterisis.maxstrain=maxstrain;
area_hysterisis.minstrain=minstrain;

end