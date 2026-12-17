$(document).ready(function() {
    $("#getDog").click(function() {

        $.get("https://dog.ceo/api/breeds/image/random", function(data) {

            // console.log(data);
            // console.log(data.message);

            var imageUrl = data.message;
            var imageElement = `<img src="${imageUrl}" alt="Random Dog Image" class="img-fluid" />`;

            console.log(imageElement);

            $("#dogImageContainer").html(imageElement);
        });

    });
});
