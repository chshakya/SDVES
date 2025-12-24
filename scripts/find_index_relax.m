function state_change_index=find_index_relax(da_ta)

% da_ta=data_set.data.strain(indices_1(3):indices_1(4));
diff_data=abs(diff(da_ta));
tol_erance=5e-6;
lo_gic=diff_data<tol_erance;
index_change=find(lo_gic,2);
state_change_index=index_change(2);
end