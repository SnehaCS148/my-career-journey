# Artificial Intelligence & Machine Learning

> **Teach machines patterns; teach yourself not to trust a model just
> because it sounds confident. 🤖**

## 🌷 What is this subject, and why should I care?

AI studies systems that perform tasks associated with intelligence.
Machine learning builds models that infer patterns from data and make
predictions or decisions.

## 🧭 Prerequisites

Python, functions, basic linear algebra, probability, statistics and
comfort with graphs.

## 📚 Detailed syllabus with explanations

This is a learning curriculum, not a claim that every item belongs to
one university's official syllabus. Match the academic portion against
the current AKTU syllabus separately.

### 1. Mathematical foundations

Study vectors, matrices, dot products, derivatives, probability
distributions, expectation, variance and statistical sampling. Focus on
the maths needed to understand model behaviour.

### 2. Data workflow

Collect, inspect, clean, label, split and transform data. Understand
missing values, leakage, imbalance, bias, feature engineering and
reproducibility.

### 3. Supervised learning

Learn regression and classification, linear/logistic regression,
decision trees, ensembles, SVM concepts and nearest neighbours. Compare
baselines before complex models.

### 4. Unsupervised learning

Study clustering, dimensionality reduction, anomaly detection and
representation learning. Evaluate results when labels are unavailable.

### 5. Evaluation and generalisation

Understand train/validation/test splits, cross-validation, overfitting,
underfitting, regularisation, precision, recall, F1, ROC-AUC and
calibration.

### 6. Neural networks

Learn neurons, layers, activation functions, loss functions,
backpropagation, gradient descent, optimisers and regularisation.

### 7. Deep learning and sequence models

Explore CNNs, RNNs, attention and Transformers. Understand embeddings,
tokenisation and the high-level training/inference lifecycle.

### 8. NLP and retrieval

Study text preprocessing, vector representations, semantic search,
chunking, retrieval, reranking and RAG evaluation.

### 9. Deployment and responsible AI

Learn inference APIs, latency/cost trade-offs, monitoring, drift,
privacy, safety, explainability and human review.

## 👀 Concept visualisation

``` text
Raw data --> Clean / label --> Train model --> Evaluate
                                      |             |
                                      v             v
                                Model artefact <-- Improve
                                      |
                                      v
                               Deploy + monitor
```

## 🏙️ Practical applications

-   Spam and fraud detection.
-   Recommendation and ranking.
-   Document classification and search.
-   Forecasting demand or resource use.
-   Assistive interfaces using language models.

## 🧪 Practical labs

-   [ ] Build a baseline classifier and report precision/recall.
-   [ ] Compare train and test performance to detect overfitting.
-   [ ] Create a text search prototype with embeddings.
-   [ ] Evaluate a RAG pipeline using a small question-answer test set.

## 🧩 Problems and exercises

-   [ ] Choose suitable metrics for an imbalanced dataset.
-   [ ] Detect data leakage in a preprocessing pipeline.
-   [ ] Compare a simple baseline with a more complex model.
-   [ ] Investigate model drift after data distribution changes.

## 🧠 Engineering case study

A fake-news classifier performs well on a random test split but fails on
newer articles. Investigate temporal leakage, source bias, distribution
shift and evaluation design before claiming the model is reliable.

### Case-study method

1.  Define the problem and the user/system affected.
2.  List constraints, assumptions and available evidence.
3.  Draw the system or trace the relevant data/control flow.
4.  Compare at least two approaches and explain trade-offs.
5.  Implement or simulate a small solution.
6.  Test normal cases, edge cases and failure cases.
7.  Write down what you learned and what remains uncertain.

## ✅ Mastery checklist

-   [ ] I can explain the core ideas without reading notes.
-   [ ] I can solve representative problems independently.
-   [ ] I can implement the important concepts.
-   [ ] I can debug a failure and explain its cause.
-   [ ] I can apply the subject to a realistic case.
-   [ ] I can explain trade-offs and limitations.

## 📎 Learning resources

-   https://scikit-learn.org/stable/user_guide.html
-   https://www.deeplearningbook.org/
-   https://pytorch.org/tutorials/
-   https://developers.google.com/machine-learning/crash-course

## 📝 Learning log

  -----------------------------------------------------------------------
  Date              Concept / lab     Evidence (commit, Confidence (1--5)
                                      notes, test)      
  ----------------- ----------------- ----------------- -----------------
  YYYY-MM-DD                                            

  -----------------------------------------------------------------------

## 🌱 Final reminder

Do not mark this subject complete because you watched a playlist. Mark
progress when you can explain, implement, test and apply the ideas. Tiny
consistent commits beat heroic plans that never leave the README. 💗
