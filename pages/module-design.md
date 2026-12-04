# module-design

## Judge it by

1. The proposed interface is written out concretely, and the callers need fewer steps than they do now.
2. Every real caller was found in your project and rewritten against the proposal in the reply; one left out is named with the reason, and no caller was made up from a plan or a guess.
3. For each rewritten caller it says what that caller must still know about the part's insides.
4. It names where checks can meet the part without reaching inside it.
5. Nothing in your code was changed; with no caller yet, it said so and took callers from your request.
