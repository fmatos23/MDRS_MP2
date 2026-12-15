function A = linkAvailability(L,MTTR,CC)
% A = linkAvailability(L,MTTR,CC)
% Link availability model of Vasseur et al. (2004):
%   MTBF = CC*365*24 / length  [hours],   A = MTBF / (MTBF + MTTR)
% L(i,j) = inf for non existing links gives A(i,j) = 0; diagonal gives 1.
    MTBF = (CC*365*24)./L; %horas entre avarias de cada cabo
    A = MTBF./(MTBF + MTTR); %fração de tempo em que cada cabo funciona
    A(isnan(A)) = 1;
end
