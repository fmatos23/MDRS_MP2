function a = pathAvailability(path,A)
% a = pathAvailability(path,A)
% Availability of a routing path (sequence of nodes): product of the
% availabilities of its links (routers have availability 1.0).
    a = 1;
    for j = 2:length(path)
        a = a*A(path(j-1),path(j));
    end
end
