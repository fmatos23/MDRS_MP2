function lb = lbEnergy(sol,net)
% Lower bound of the energy (assumes no upgrades), computed without
% calcLinkBand1to1. Used to skip solutions that cannot be better.
    active = false(1,net.nLinks);
    for f = 1:net.nFlows
        if sol(f) > 0
            active = active | net.workLinks{f}(sol(f),:);
        end
    end
    lb = 4*sum(~active) + sum(14 + 0.1*net.len(active));
end
