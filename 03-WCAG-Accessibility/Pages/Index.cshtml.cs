using System.ComponentModel.DataAnnotations;
using Microsoft.AspNetCore.Mvc;
using Microsoft.AspNetCore.Mvc.RazorPages;

namespace AccessibilityDemo.Pages;

public class IndexModel : PageModel
{
    [BindProperty]
    public FeedbackInput Input { get; set; } = new();

    public string? StatusMessage { get; private set; }

    public void OnGet() { }

    public IActionResult OnPost()
    {
        if (!ModelState.IsValid)
        {
            return Page();
        }

        // Demo only: do not persist or log personal data.
        StatusMessage = "Thank you. Your feedback was received in this demo.";
        ModelState.Clear();
        Input = new FeedbackInput();
        return Page();
    }

    public sealed class FeedbackInput
    {
        [Required(ErrorMessage = "Enter your full name.")]
        [StringLength(120, ErrorMessage = "Name must be 120 characters or fewer.")]
        public string Name { get; set; } = string.Empty;

        [Required(ErrorMessage = "Enter your email address.")]
        [EmailAddress(ErrorMessage = "Enter a valid email address.")]
        public string Email { get; set; } = string.Empty;

        [Required(ErrorMessage = "Choose an experience rating.")]
        [RegularExpression("^(Great|Okay|Needs improvement)$", ErrorMessage = "Choose one of the listed experience ratings.")]
        public string Rating { get; set; } = string.Empty;

        [StringLength(1000, ErrorMessage = "Comments must be 1,000 characters or fewer.")]
        public string? Comments { get; set; }
    }
}
