function plotSolution(Nodes,Links,L,R,titleStr,fileName)
% plotSolution(Nodes,Links,L,R,titleStr,fileName)
% Draws the network topology with the state of each link of an evaluated
% solution R (see evaluateSolution):
%   - solid blue line: link in operation (100 Gbps)
%   - solid red line : link in operation upgraded to 200 Gbps
%   - dashed grey    : link in sleeping mode (label shows backup capacity)
%   - line width proportional to the worst load (no failures) of the link
%   - label: "load / required capacity" (max of both directions, Gbps)
% If fileName is given, the figure is saved as a PNG file.
    fig = figure('Color','w','Position',[100 100 1000 720],'Renderer','painters');  % painters: no OpenGL
    hold on
    maxLoad = max(R.Loads(:,3:4),[],2);
    maxCap  = max(R.Cap(:,3:4),[],2);
    for i = 1:size(Links,1)
        x = Nodes(Links(i,:),1);
        y = Nodes(Links(i,:),2);
        if ~R.active(i)
            plot(x,y,'--','Color',[0.6 0.6 0.6],'LineWidth',1.2);
            col = [0.45 0.45 0.45];
        elseif R.upgraded(i)
            plot(x,y,'-','Color',[0.85 0.1 0.1],'LineWidth',1.5+6*maxLoad(i)/100);
            col = [0.75 0 0];
        else
            plot(x,y,'-','Color',[0.1 0.35 0.8],'LineWidth',1.5+6*maxLoad(i)/100);
            col = [0 0.2 0.6];
        end
        text(mean(x),mean(y),sprintf('%.0f/%.0f',maxLoad(i),maxCap(i)), ...
            'FontSize',8,'Color',col,'HorizontalAlignment','center', ...
            'BackgroundColor','w','Margin',0.5);
    end
    plot(Nodes(:,1),Nodes(:,2),'o','MarkerSize',20,'MarkerEdgeColor','k','MarkerFaceColor','w');
    for n = 1:size(Nodes,1)
        text(Nodes(n,1),Nodes(n,2),sprintf('%d',n),'HorizontalAlignment','center', ...
            'FontSize',12,'FontWeight','bold');
    end
    % legend with dummy lines
    h(1) = plot(nan,nan,'-','Color',[0.1 0.35 0.8],'LineWidth',3);
    h(2) = plot(nan,nan,'-','Color',[0.85 0.1 0.1],'LineWidth',3);
    h(3) = plot(nan,nan,'--','Color',[0.6 0.6 0.6],'LineWidth',1.2);
    legend(h,{'Active (100 Gbps)','Active, upgraded (200 Gbps)','Sleeping mode'}, ...
        'Location','southoutside','Orientation','horizontal');
    title({titleStr,sprintf(['Energy = %.1f  |  Investment = %.0f  |  Worst load = %.1f Gbps' ...
        '  |  Avail. S1 = %.5f, S2 = %.7f'],R.energy,R.invest,R.maxLoad,R.avgAvail1,R.avgAvail2), ...
        'Labels: worst load (no failures) / required capacity [Gbps]'},'FontSize',10);
    axis equal off
    hold off
    if nargin >= 6 && ~isempty(fileName)
        exportgraphics(fig,fileName,'Resolution',150);
    end
end
