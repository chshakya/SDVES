%% calculating area of hysteris loop
function area_hysterisis_incremental=hys_terisis_incremental(working_dataset)
% working_dataset=data_set(1);
no_cycles=length(working_dataset.indi_ces.index_par_load_start);
figure
for i=1:no_cycles-1
    % figure
    range_compression=working_dataset.indi_ces.index_par_load_start(i):working_dataset.indi_ces.index_par_unload_start(i);
    scatter(working_dataset.data.time(range_compression),working_dataset.data.force_N(range_compression),20,'MarkerEdgeColor',[0 0.4470 0.7410]);
    hold on
    area_compression(i)=trapz(working_dataset.data.displacement(range_compression),working_dataset.data.force_N(range_compression));
    
    range_decompression=working_dataset.indi_ces.index_par_unload_start(i):working_dataset.indi_ces.index_par_unload_end(i);
    scatter(working_dataset.data.time(range_decompression),working_dataset.data.force_N(range_decompression),20,'MarkerEdgeColor',[0.8500 0.3250 0.0980]);
        area_decompression(i)=trapz(working_dataset.data.displacement(range_decompression),working_dataset.data.force_N(range_decompression));
    maxstrain(i)=max(working_dataset.data.strain(working_dataset.indi_ces.index_par_load_start(i):working_dataset.indi_ces.index_par_unload_end(i)));
    minstrain(i)=min(working_dataset.data.strain(working_dataset.indi_ces.index_par_load_start(i):working_dataset.indi_ces.index_par_unload_end(i)));
    % hold off
end
hold off
xlabel('time')
ylabel('force')

% for i=1:no_cycles-1
%     figure
%     range_compression=working_dataset.indi_ces.index_par_load_start(i):working_dataset.indi_ces.index_par_unload_start(i);
%     scatter(working_dataset.data.displacement(range_compression),working_dataset.data.force_N(range_compression),20,'MarkerEdgeColor',[0 0.4470 0.7410]);
%     hold on
%     range_decompression=working_dataset.indi_ces.index_par_unload_start(i)-1:working_dataset.indi_ces.index_par_unload_end(i)-1;
%     scatter(working_dataset.data.displacement(range_decompression),working_dataset.data.force_N(range_decompression),20,'MarkerEdgeColor',[0.8500 0.3250 0.0980]);
%     hold off
% end
% xlabel('uN [mm]')
% ylabel('F [N]')

figure
for i=1:no_cycles-1
    range_compression=working_dataset.indi_ces.index_par_load_start(i):working_dataset.indi_ces.index_par_unload_start(i);
    scatter(working_dataset.data.time(range_compression),working_dataset.data.displacement(range_compression),20,'MarkerEdgeColor',[0 0.4470 0.7410]);
    hold on
    range_decompression=working_dataset.indi_ces.index_par_unload_start(i):working_dataset.indi_ces.index_par_unload_end(i);
    scatter(working_dataset.data.time(range_decompression),working_dataset.data.displacement(range_decompression),20,'MarkerEdgeColor',[0.8500 0.3250 0.0980]);
end
hold off
xlabel('time')
ylabel('displacement')
%% return value assignment
area_hysterisis_incremental.hysterisis=area_compression+area_decompression;
area_hysterisis_incremental.compression= area_compression;
area_hysterisis_incremental.decompression=area_decompression;
area_hysterisis_incremental.maxstrain=maxstrain;
area_hysterisis_incremental.minstrain=minstrain;

end