unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, FileUtil, TAGraph, TASeries, TAFuncSeries, Forms, Controls,
  Graphics, Dialogs, StdCtrls, ExtCtrls, ComCtrls, math;

type
  arraybaru= array [-99999..99999] of extended;

  { TForm1 }

  TForm1 = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Chart1: TChart;
    Chart1LineSeries1: TLineSeries;
    Chart1LineSeries2: TLineSeries;
    Chart1LineSeries3: TLineSeries;
    Chart1LineSeries4: TLineSeries;
    Chart6ConstantLine1: TConstantLine;
    Chart7LineSeries1: TLineSeries;
    Edit8: TEdit;
    Label12: TLabel;
    TrackBar3: TTrackBar;
    zero: TLineSeries;
    Chart2: TChart;
    Chart2BSplineSeries1: TBSplineSeries;
    Chart3: TChart;
    Chart3LineSeries1: TLineSeries;
    Chart4: TChart;
    Chart4BSplineSeries1: TBSplineSeries;
    Chart5: TChart;
    Chart5BSplineSeries1: TBSplineSeries;
    Chart6: TChart;
    Chart6BSplineSeries1: TBSplineSeries;
    Chart7: TChart;
    Edit1: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    GroupBox4: TGroupBox;
    Label1: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label13: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    RadioButton1: TRadioButton;
    RadioButton2: TRadioButton;
    RadioButton3: TRadioButton;
    RadioButton4: TRadioButton;
    TrackBar1: TTrackBar;
    TrackBar2: TTrackBar;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure inputsig;
    procedure pole(rr: extended; tetaa: extended);
    procedure RadioButton1Change(Sender: TObject);
    procedure RadioButton2Change(Sender: TObject);
    procedure RadioButton3Change(Sender: TObject);
    procedure RadioButton4Change(Sender: TObject);
    procedure TrackBar1Change(Sender: TObject);
    procedure TrackBar2Change(Sender: TObject);
    procedure lpf(rr: extended; tetaa: extended);
    procedure hpf(rr: extended; tetaa: extended);
    procedure bsf(rr: extended; tetaa: extended);
    procedure bpf(rr: extended; tetaa: extended);
    procedure TrackBar3Change(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;
  t, i,j, n, fs: integer;
  xp, yp, xp1, yp1, xp11, yp11, teta, r, xx, teta1, r1: extended;
  a1, f1, a2, f2, mean, stdev, fcut: extended;
  jmldata: integer = 200;
  sinus, wn, x: arraybaru;
  y, num, denum, magnitude, realnum, imajnum, realdenum, imajdenum, phase: arraybaru; //lpf
  y1, num1, denum1, magnitude1, realnum1, imajnum1, realdenum1, imajdenum1, phase1: arraybaru;  //hpf
  y2, num2, denum2, magnitude2, realnum2, imajnum2, realdenum2, imajdenum2, phase2: arraybaru;  //bsf
  y3, num3, denum3, magnitude3, realnum3, imajnum3, realdenum3, imajdenum3, phase3: arraybaru;  //bpf


implementation

{$R *.frm}

{ TForm1 }

procedure TForm1.FormCreate(Sender: TObject);
begin
   for t:=-1000 to 1000 do
   begin
   chart1lineseries1.AddXY(t/1000, abs(sqrt(1- power(t/1000,2))));
   end;

   for t:=1000 downto -1000 do
   begin
   chart1lineseries1.AddXY(t/1000, -abs(sqrt(1- power(t/1000,2))));
   end;
end;

procedure Tform1.pole(rr: extended; tetaa: extended);  //PLOT POLE
begin
   chart1lineseries2.Clear;
   chart1lineseries3.Clear;
   //r:= 0.1*trackbar1.Position;
   //teta:= trackbar2.Position*pi/180;

   xp1:=rr*cos(tetaa);
   yp1:=rr*sin(tetaa);
   xp11:=rr*cos(-tetaa);
   yp11:=rr*sin(-tetaa);
   chart1lineseries2.AddXY(xx,0); //pole positif
   chart1lineseries2.AddXY(xp1,yp1);
   chart1lineseries3.AddXY(xx,0); //pole negatif
   chart1lineseries3.AddXY(xp11,yp11);
   label10.Caption:= floattostr(rr);
   label11.Caption:= inttostr(trackbar2.Position);
end;

procedure TForm1.RadioButton1Change(Sender: TObject);
begin
   zero.Clear;
   zero.AddXY(-1,0);
   zero.AddXY(-1,0);
end;

procedure TForm1.RadioButton2Change(Sender: TObject);
begin
  zero.Clear;
   zero.AddXY(1,0);
   zero.AddXY(1,0);
end;

procedure TForm1.RadioButton3Change(Sender: TObject);
begin
   zero.Clear;
   zero.AddXY(1*cos(trackbar2.Position*pi/180),-1*sin(trackbar2.Position*pi/180));
   zero.AddXY(1*cos(trackbar2.Position*pi/180),1*sin(trackbar2.Position*pi/180));
end;

procedure TForm1.RadioButton4Change(Sender: TObject);
begin
  zero.Clear;
   zero.AddXY(-1,0);
   zero.AddXY(1,0);
end;

procedure TForm1.TrackBar1Change(Sender: TObject);
begin
  r:= 0.1*trackbar1.Position;
  teta:= trackbar2.Position*pi/180;
  pole(r, teta);
end;

procedure TForm1.TrackBar2Change(Sender: TObject);
begin
  zero.Clear;
  r:= 0.1*trackbar1.Position;
  teta:= trackbar2.Position*pi/180;
  pole(r, teta);

  if radiobutton3.Checked = true then
  begin
   zero.AddXY(1*cos(trackbar2.Position*pi/180),-1*sin(trackbar2.Position*pi/180));
   zero.AddXY(1*cos(trackbar2.Position*pi/180),1*sin(trackbar2.Position*pi/180));
  end;
end;

procedure Tform1.inputsig; //SINYAL INPUT
begin
   chart2bsplineseries1.Clear;
   chart3lineseries1.Clear;
   chart4bsplineseries1.Clear;
   fs:= strtoint(edit7.Text);
   f1:= strtofloat(edit1.Text);
   a1:= strtofloat(edit3.Text);
   f2:= strtofloat(edit2.Text);
   a2:= strtofloat(edit4.Text);
   mean:= strtofloat(edit5.Text);
   stdev:= strtofloat(edit6.Text);
   for i:= 0 to (jmldata-1) do
   begin
    sinus[i]:= a1*sin(2*pi*f1*i/fs) + a2*sin(2*pi*f2*i/fs);
    wn[i]:= randg(mean,stdev);
    x[i]:= sinus[i] + wn[i];
    chart2bsplineseries1.AddXY(i, sinus[i]);
    chart3lineseries1.AddXY(i, wn[i]);
    chart4bsplineseries1.AddXY(i, x[i]);
   end;
end;

procedure TForm1.Button1Click(Sender: TObject);
begin
   inputsig;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
   r:= trackbar1.Position/10;
   teta:= trackbar2.Position*pi/180;

   fcut:= trackbar2.Position/(360/fs);
   edit8.Text:= floattostr(fcut);
   chart6constantline1.Position:= fcut;

   if radiobutton1.Checked = true then
   begin
   lpf(r, teta);
   end else
   if radiobutton2.Checked= true then
   begin
   hpf(r, teta);
   end else
   if radiobutton3.Checked= true then
   begin
   bsf(r, teta);
   end else
   if radiobutton4.Checked= true then
   begin
   bpf(r, teta);
   end;
end;

procedure Tform1.LPF(rr: extended; tetaa: extended);
begin
  chart6bsplineseries1.Clear;
  chart5bsplineseries1.Clear;
  chart7lineseries1.Clear;

   for i:= 0 to (jmldata-1) do
   begin
   y[-i] := y[0];
   x[-i] := x[0];
   y[jmldata+i] := y[jmldata-1];
   x[jmldata+i] := x[jmldata-1];
   end;

   for n:= 0 to (jmldata-1) do
   begin
    y[n]:= x[n] + (2*x[n-1]) + x[n-2] + (2*cos(tetaa)*rr*y[n-1]) - (sqr(rr)*y[n-2]);
    chart5bsplineseries1.AddXY(n, y[n]);
   end;

   for j:= 0 to (fs div 2) do
   begin
    num[j]:= sqr(cos(2*2*pi*j/fs) + (2*cos(2*pi*j/fs)) + 1) + sqr(sin(2*2*pi*j/fs) + (2*sin(2*pi*j/fs)));
    denum[j]:= sqr(cos(2*2*pi*j/fs) - (2*rr*cos(tetaa)*cos(2*pi*j/fs)) + sqr(rr)) + sqr(sin(2*2*pi*j/fs) - (2*rr*cos(tetaa)*sin(2*pi*j/fs)));
    magnitude[j]:= (sqrt(num[j] / denum[j]));
    chart6bsplineseries1.AddXY(j, magnitude[j]);
   end;

   for j:= 0 to (fs div 2) do
   begin
    realnum[j]:= cos(2*2*pi*j/fs) + (2*cos(2*pi*j/fs) + 1);
    imajnum[j]:= sin(2*2*pi*j/fs) + (2*sin(2*pi*j/fs));
    realdenum[j]:= cos(2*2*pi*j/fs) - (2*rr*cos(tetaa)*cos(2*pi*j/fs) + sqr(rr));
    imajdenum[j]:= sin(2*2*pi*j/fs) - (2*rr*cos(tetaa)*sin(2*pi*j/fs));
    phase[j]:= (180/pi)*(arctan2(imajnum[j], realnum[j]) - arctan2(imajdenum[j], realdenum[j]));
    SetExceptionMask(GetExceptionMask + [exZeroDivide]);
    chart7lineseries1.AddXY((j*2*pi/fs), phase[j]);
   end;
end;

procedure Tform1.hpf(rr: extended; tetaa: extended);
begin
   chart6bsplineseries1.Clear;
   chart5bsplineseries1.Clear;
   chart7lineseries1.Clear;

   for i:= 0 to (jmldata-1) do
   begin
   y1[-i] := y1[0];
   x[-i] := x[0];
   y1[jmldata+i] := y1[jmldata-1];
   x[jmldata+i] := x[jmldata-1];
   end;

   for n:= 0 to (jmldata-1) do
   begin
    y1[n]:= x[n] - (2*x[n-1]) + x[n-2] + (2*cos(tetaa)*rr*y1[n-1]) - sqr(rr)*y1[n-2];
    chart5bsplineseries1.AddXY(n, y1[n]);
   end;

   for j:= 0 to (fs div 2) do
   begin
    num1[j]:= sqr(cos(4*pi*j/fs) - (2*cos(2*pi*j/fs)) + 1) + sqr(sin(4*pi*j/fs) - (2*sin(2*pi*j/fs)));
    denum1[j]:= sqr(cos(4*pi*j/fs) - (2*rr*cos(tetaa)*cos(2*pi*j/fs)) + sqr(rr)) + sqr(sin(4*pi*j/fs) - (2*rr*cos(tetaa)*sin(2*pi*j/fs)));
    magnitude1[j]:= (sqrt(num1[j]/ denum1[j]));
    //SetExceptionMask(GetExceptionMask + [exZeroDivide]);
    chart6bsplineseries1.AddXY(j, magnitude1[j]);
end;

   for j:= 0 to (fs div 2) do
   begin
    realnum1[j]:= cos(4*pi*j/fs) - (2*cos(2*pi*j/fs)) + 1;
    imajnum1[j]:= sin(4*pi*j/fs) - (2*sin(2*pi*j/fs));
    realdenum1[j]:= cos(4*pi*j/fs) - (2*rr*cos(tetaa)*cos(2*pi*j/fs)) + sqr(rr);
    imajdenum1[j]:= sin(4*pi*j/fs) - (2*rr*cos(tetaa)*sin(2*pi*j/fs));
    phase1[j]:= (180/pi)*(arctan2(imajnum1[j], realnum1[j]) - arctan2(imajdenum1[j], realdenum1[j]));
    SetExceptionMask(GetExceptionMask + [exZeroDivide]);
    chart7lineseries1.AddXY((j*2*pi/fs), phase1[j])
   end;
end;

procedure Tform1.bsf(rr: extended; tetaa: extended);
begin
   chart6bsplineseries1.Clear;
   chart5bsplineseries1.Clear;
   chart7lineseries1.Clear;

    for i:= 0 to (jmldata-1) do
   begin
   y2[-i] := y2[0];
   x[-i] := x[0];
   y2[jmldata+i] := y2[jmldata-1];
   x[jmldata+i] := x[jmldata-1];
   end;

   for n:= 0 to (jmldata-1) do
   begin
    y2[n]:= x[n] - (2*cos(tetaa)*x[n-1]) + x[n-2] + (2*cos(tetaa)*rr*y2[n-1]) - sqr(rr)*y2[n-2];
    chart5bsplineseries1.AddXY(n, y2[n]);
   end;

   for j:= 0 to (fs div 2) do
   begin
    num2[j]:= sqr(cos(4*pi*j/fs) - (2*cos(2*pi*j/fs)*cos(tetaa)) + 1) + sqr(sin(4*pi*j/fs) - (2*sin(2*pi*j/fs)*cos(tetaa)));
    denum2[j]:= sqr(cos(4*pi*j/fs) - (2*rr*cos(tetaa)*cos(2*pi*j/fs)) + sqr(rr)) + sqr(sin(4*pi*j/fs) - (2*rr*cos(tetaa)*sin(2*pi*j/fs)));
    magnitude2[j]:= (sqrt(num2[j]/ denum2[j]));
   // SetExceptionMask(GetExceptionMask + [exZeroDivide]);
    chart6bsplineseries1.AddXY(j, magnitude2[j]);
end;

   for j:= 0 to (fs div 2) do
   begin
    realnum2[j]:= cos(4*pi*j/fs) - (2*cos(2*pi*j/fs)*cos(tetaa)) + 1;
    imajnum2[j]:= sin(4*pi*j/fs) - (2*sin(2*pi*j/fs)*cos(tetaa));
    realdenum2[j]:= cos(4*pi*j/fs) - (2*rr*cos(tetaa)*cos(2*pi*j/fs)) + sqr(rr);
    imajdenum2[j]:= sin(4*pi*j/fs) - (2*rr*cos(tetaa)*sin(2*pi*j/fs));
    phase2[j]:= (180/pi)*(arctan2(imajnum2[j], realnum2[j]) - arctan2(imajdenum2[j], realdenum2[j]));
    SetExceptionMask(GetExceptionMask + [exZeroDivide]);
    chart7lineseries1.AddXY((j*2*pi/fs), phase2[j]);
   end;

end;

procedure Tform1.bpf(rr: extended; tetaa: extended);
begin
   chart6bsplineseries1.Clear;
   chart5bsplineseries1.Clear;
   chart7lineseries1.Clear;

   for i:= 0 to (jmldata-1) do
   begin
   y3[-i] := y3[0];
   x[-i] := x[0];
   y3[jmldata+i] := y3[jmldata-1];
   x[jmldata+i] := x[jmldata-1];
   end;

   for n:= 0 to (jmldata-1) do
   begin
    y3[n]:= x[n] - x[n-2]+ (2*cos(tetaa)*rr*y3[n-1]) - sqr(rr)*y3[n-2];
    chart5bsplineseries1.AddXY(n, y3[n]);
   end;

   for j:= 0 to (fs div 2) do
   begin
    num3[j]:= sqr(cos(4*pi*j/fs) - 1) + sqr(sin(4*pi*j/fs));
    denum3[j]:= sqr(cos(4*pi*j/fs) - (2*rr*cos(tetaa)*cos(2*pi*j/fs)) + sqr(rr)) + sqr(sin(4*pi*j/fs) - (2*rr*cos(tetaa)*sin(2*pi*j/fs)));
    magnitude3[j]:= (sqrt(num3[j]/ denum3[j]));
    //SetExceptionMask(GetExceptionMask + [exZeroDivide]);
    chart6bsplineseries1.AddXY(j, magnitude3[j]);
end;

   for j:= 0 to (fs div 2) do
   begin
    realnum3[j]:= cos(4*pi*j/fs) - 1;
    imajnum3[j]:= sin(4*pi*j/fs);
    realdenum3[j]:= cos(4*pi*j/fs) - (2*rr*cos(tetaa)*cos(2*pi*j/fs)) + sqr(rr);
    imajdenum3[j]:= sin(4*pi*j/fs) - (2*rr*cos(tetaa)*sin(2*pi*j/fs));
    phase3[j]:= (180/pi)*(arctan2(imajnum3[j], realnum3[j]) - arctan2(imajdenum3[j], realdenum3[j]));
    SetExceptionMask(GetExceptionMask + [exZeroDivide]);
    chart7lineseries1.AddXY((j*2*pi/fs), phase3[j]);
   end;

end;

procedure TForm1.TrackBar3Change(Sender: TObject);
begin
   trackbar3.Max:= fs div 2;
   fcut:= trackbar3.Position;
   teta1:= fcut*(360/fs)*pi/180;
   r1:= 0.1*trackbar1.Position;
   pole(r1, teta1);
   edit8.Text:= floattostr(fcut);
   chart6constantline1.Position:= fcut;
   if radiobutton1.Checked = true then
   begin
   lpf(r1, teta1);
   end else
   if radiobutton2.Checked= true then
   begin
   hpf(r1, teta1);
   end else
   if radiobutton3.Checked= true then
   begin
   bsf(r1, teta1);
   end else
   if radiobutton4.Checked= true then
   begin
   bpf(r1, teta1);
   end;
end;

end.

