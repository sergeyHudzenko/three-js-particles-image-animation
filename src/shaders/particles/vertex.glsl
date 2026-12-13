uniform vec2 uResolution;
uniform sampler2D uPictureTexture;
uniform sampler2D uDisplaycementTexture;

varying vec3 vColor;

attribute float aIntencity;
attribute float aAngle;

void main()
{
    // Displaycement
    vec3 newPosition = position;
    float displacementIntensity = texture(uDisplaycementTexture, uv).r;
    displacementIntensity = smoothstep(0.1,0.3, displacementIntensity);

    vec3 displaycement = vec3(cos(aAngle) * 0.2, sin(aAngle)  * 0.2, 1.0);

    displaycement = normalize(displaycement);

    displaycement *= displacementIntensity;
    displaycement *= 3.0;
    displaycement *= aIntencity;

    newPosition += displaycement;


    // Final positionxw
    vec4 modelPosition = modelMatrix * vec4(newPosition, 1.0);
    vec4 viewPosition = viewMatrix * modelPosition;
    vec4 projectedPosition = projectionMatrix * viewPosition;
    gl_Position = projectedPosition;

    // Picture 
    float pictureIntensity = texture(uPictureTexture, uv).r;

    // Point size
    gl_PointSize = 0.15 * pictureIntensity * uResolution.y;
    gl_PointSize *= (1.0 / - viewPosition.z);
    
    // Varying
    vColor = vec3(pow(pictureIntensity, 2.0));
}