function plotFlowPaths(Nodes,Links,sP,Solution,T,flows,A,titleStr,fileName)
% plotFlowPaths(Nodes,Links,sP,Solution,T,flows,A,titleStr,fileName)
% Draws one small map per flow in vector 'flows' with its service path
% (solid blue) and, if it exists, its backup path (dashed orange).
% The title of each map shows the flow and its availability.
% Saves the figure as PNG if fileName is given.
    nF   = length(flows);
    nCol = 5;
    nRow = ceil(nF/nCol);
    fig = figure('Color','w','Position',[50 50 1500 300*nRow+60],'Renderer','painters');  % painters: no OpenGL
    tl = tiledlayout(nRow,nCol,'TileSpacing','compact','Padding','compact');
    for k = 1:nF
        f = flows(k);
        nexttile; hold on
        for i = 1:size(Links,1)
            plot(Nodes(Links(i,:),1),Nodes(Links(i,:),2),'-','Color',[0.85 0.85 0.85],'LineWidth',1);
        end
        p  = sP{1,f}{Solution(f)};
        a1 = pathAvailability(p,A);
        hasBackup = ~isempty(sP{2,f});
        if hasBackup
            b  = sP{2,f}{Solution(f)};
            a2 = pathAvailability(b,A);
            plot(Nodes(b,1),Nodes(b,2),'--','Color',[0.95 0.5 0.1],'LineWidth',2.5);
            av = 1-(1-a1)*(1-a2);
        else
            av = a1;
        end
        plot(Nodes(p,1),Nodes(p,2),'-','Color',[0.1 0.35 0.8],'LineWidth',3);
        plot(Nodes(:,1),Nodes(:,2),'o','MarkerSize',9,'MarkerEdgeColor',[0.4 0.4 0.4],'MarkerFaceColor','w');
        plot(Nodes(T(f,1:2),1),Nodes(T(f,1:2),2),'o','MarkerSize',11,'MarkerEdgeColor','k','MarkerFaceColor',[1 0.9 0.3]);
        for n = 1:size(Nodes,1)
            text(Nodes(n,1),Nodes(n,2),sprintf('%d',n),'HorizontalAlignment','center','FontSize',7);
        end
        title(sprintf('%d \\rightarrow %d  (A = %.6f)',T(f,1),T(f,2),av),'FontSize',9);
        axis equal off
        hold off
    end
    if any(cellfun(@(c) ~isempty(c), sP(2,flows)))
        sub = 'solid blue = service path, dashed orange = backup path';
    else
        sub = 'solid blue = routing path';
    end
    title(tl,{titleStr,sub},'FontSize',12,'FontWeight','bold');
    if nargin >= 9 && ~isempty(fileName)
        exportgraphics(fig,fileName,'Resolution',150);
    end
end
