import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    x: { type: Array },
    y: { type: Array },
    name: { type: String },
    xAxis: { type: String },
    yAxis: { type: String },
    title: { type: String },
    color: { type: String, default: "blue" }
  }

  connect() {
    this.#prepareChart();
    console.log(this.xAxisValue)
  }

  #prepareChart() {
    const trace = {
      x: this.xValue,
      y: this.yValue,
      type: "scatter",
      mode: "lines",
      line: { shape: "spline", color: this.colorValue, width: 1 },
      name: this.nameValue,
    };

    const layout = {
      title: this.titleValue,
      xaxis: { 
        title: {
          text: this.xAxisValue,
        }
      },
      yaxis: { 
        title: {
          text: this.yAxisValue,
        }
      }
    };

    Plotly.newPlot(this.element, [trace], layout);
  }
}
